From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: Cannot connect to Internet properly
Date: Thu, 18 Dec 2025 09:08:02 +0000
Message-ID: <471899.c3669230941@nixpkgs.nixlore.dev>
In-Reply-To: <471899@nixpkgs.nixlore.dev>
References: <471899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471899#issuecomment-3669230941
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry that i can't reproduce it, does this issue exist in the x11 backend (`export QT_QPA_PLATFORM=xcb` then launch it)? I'm not really sure if this is related with Wayland, but `libpeony-wpsprint-menu-plugin.so` has been remove when packaging, considering that KylinOS use peony (note that nixpkgs doesn't have related libraries), maybe we should add it back.

However, due to the lack of relevant equipment and experience on KylinOS for maintainers, this issue requires further research.

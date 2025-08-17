From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruri: 3.8 -> 3.9.1
Date: Sun, 17 Aug 2025 06:01:58 +0000
Message-ID: <433118.c3194155669@nixpkgs.nixlore.dev>
In-Reply-To: <433118@nixpkgs.nixlore.dev>
References: <433118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433118#issuecomment-3194155669
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like there's something wrong with your environment.  We don't use ninja for cmake by default unless you explicitly have it in nativeBuildInputs.

https://github.com/NixOS/nixpkgs/blob/91dc47bffdacb700459381eabff5ae180b5fa476/pkgs/by-name/cm/cmake/setup-hook.sh#L118-L120

https://github.com/NixOS/nixpkgs/blob/91dc47bffdacb700459381eabff5ae180b5fa476/pkgs/by-name/ni/ninja/setup-hook.sh#L76-L78

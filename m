From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nautilus: artifacts and crash after update to mesa 25.3.0, also affects other GTK4 applications
Date: Fri, 21 Nov 2025 09:21:59 +0000
Message-ID: <463220.c3562126441@nixpkgs.nixlore.dev>
In-Reply-To: <463220@nixpkgs.nixlore.dev>
References: <463220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463220#issuecomment-3562126441
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah AMD has a workaround for this problem, but also, GTK 4.20.3 supposedly has a fix. Can you try applying https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/38373?

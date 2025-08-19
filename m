From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tetrio: Insanely laggy after system rebuild, unstable branch (Wayland)
Date: Tue, 19 Aug 2025 05:05:42 +0000
Message-ID: <434903.c3199217740@nixpkgs.nixlore.dev>
In-Reply-To: <434903@nixpkgs.nixlore.dev>
References: <434903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434903#issuecomment-3199217740
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have NIXOS_OZONE_WL set? if that doesn't fix, perhaps `--disable-gpu-sandbox` as a command line flag might help...

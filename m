From: "gabbieblue" <gabbieblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: owncloud-client: crashes with error module "kvantum" is not installed
Date: Mon, 02 Feb 2026 02:10:29 +0000
Message-ID: <485088.c3832551896@nixpkgs.nixlore.dev>
In-Reply-To: <485088@nixpkgs.nixlore.dev>
References: <485088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485088#issuecomment-3832551896
X-GitHub-Login: gabbieblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * If I `unset` the variable `$QT_STYLE_OVERRIDE` and then `export QT_QPA_PLATFORM=wayland`, it works though.

Fixed it for me, thanks! I only needed to unset QT_STYLE_OVERRIDE, owncloud launched just fine without QT_QPA_PLATFORM set

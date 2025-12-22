From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: override.config.php still garbage collected
Date: Mon, 22 Dec 2025 14:45:23 +0000
Message-ID: <471903.c3682374159@nixpkgs.nixlore.dev>
In-Reply-To: <471903@nixpkgs.nixlore.dev>
References: <471903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471903#issuecomment-3682374159
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you working with impermanence specifically? Is this some tmpfs and you mount `config.services.nextcloud.home` at boot?

Also, is there an `override.config.php` when you umount `home`? Could be a timing issue with the symlink being created on the wrong fs 🤔

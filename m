From: "averyterrel" <averyterrel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/age: nixos-rebuild-ng activation regression with passphrase-protected SSH identities
Date: Wed, 14 Oct 2026 01:34:25 +0000
Message-ID: <501709.c6158903154@nixpkgs.nixlore.dev>
In-Reply-To: <501709@nixpkgs.nixlore.dev>
References: <501709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501709#issuecomment-6158903154
X-GitHub-Login: averyterrel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe #506897 was what broke this, and all other input required to properly switch configurations. I'm experiencing the same with age-plugin-yubikey through sops-nix. I believe this would also affect any password-protected GPG keys.

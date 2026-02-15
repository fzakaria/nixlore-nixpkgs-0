From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sun, 15 Feb 2026 16:54:32 +0000
Message-ID: <482741.rc2809700589@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2807332286@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2807332286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2809700589
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

```nix
  # There are integration tests that are failing during the build that are
  # presumably due to nix build isolation.
```
If it is only some tests you can try and disable the failing tests using https://nixos.org/manual/nixpkgs/stable/#ssec-skip-go-tests
Its better to have some tests than to not have any.

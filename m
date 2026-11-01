From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-terminal: init at 0.14.8
Date: Sun, 01 Nov 2026 16:58:02 +0000
Message-ID: <581776.rc4436535378@nixpkgs.nixlore.dev>
In-Reply-To: <581776.rc4436401712@nixpkgs.nixlore.dev>
References: <581776@nixpkgs.nixlore.dev> <581776.rc4436401712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581776#discussion_r4436535378
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix

If this package has no tests, and if it doesn't support `versionCheckHook`, then yes, we need to set:
```nix
# No python tests nor --version flag
doCheck = false;
```

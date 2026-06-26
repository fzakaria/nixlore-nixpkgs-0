From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaytreesave: init at 0.4.0
Date: Fri, 26 Jun 2026 03:21:37 +0000
Message-ID: <502949.rc3478940704@nixpkgs.nixlore.dev>
In-Reply-To: <502949.patch.b9e8d5cf65ec@nixpkgs.nixlore.dev>
References: <502949@nixpkgs.nixlore.dev> <502949.patch.b9e8d5cf65ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502949#discussion_r3478940704
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaytreesave/package.nix b/pkgs/by-name/sw/swaytreesave/package.nix

```suggestion
nativeInstallCheckInputs = [ versionCheckHook ];
doInstallCheck = true;
```
https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
could you add this please?

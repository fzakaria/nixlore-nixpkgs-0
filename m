From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 18:06:28 +0000
Message-ID: <477313.rc2971858057@nixpkgs.nixlore.dev>
In-Reply-To: <477313.patch.f2233d187d1f@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.patch.f2233d187d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2971858057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3477,21 +3477,19 @@ self: super: with self; {
> [...]
> +          hash = "sha256-w1Rb/uDG37QLd/tLurr5mdguYAabn20ovLbPAEyMXA8=";
> +        };
> +        installTargets = [
> +          "install"
> +          "install-lib-sta"
> +        ];
> +      }
> +    );

```suggestion
```

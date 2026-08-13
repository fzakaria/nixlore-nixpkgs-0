From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workrave: 1.10.54 -> 1.11.1
Date: Thu, 13 Aug 2026 14:07:18 +0000
Message-ID: <550174.rc3776066509@nixpkgs.nixlore.dev>
In-Reply-To: <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
References: <550174@nixpkgs.nixlore.dev> <550174.patch.e6c937b20a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550174#discussion_r3776066509
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix

one minor thing.

```suggestion
    tag = ("v" + (lib.replaceString "." "_" finalAttrs.version));
    hash = "sha256-NfGgcJyTKokcAIffO7YrW3Zs8AHFJGyRaXOvw+n5KZk=";
```

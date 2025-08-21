From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doxx: init at unstable-2025-08-19
Date: Thu, 21 Aug 2025 12:27:13 +0000
Message-ID: <435546.rc2290903445@nixpkgs.nixlore.dev>
In-Reply-To: <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
References: <435546@nixpkgs.nixlore.dev> <435546.patch.f67929f0b4f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435546#discussion_r2290903445
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/doxx/default.nix b/pkgs/tools/text/doxx/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "doxx";
> +  # Pin to a known-good commit until upstream publishes releases.
> +  # (Aug 19, 2025: fix multilevel lists and numbered headings; see upstream changelog)
> +  # https://github.com/bgreenwell/doxx/commit/ccb407983be5f7da44f8576955e3c115a6da0c9b
> +  version = "unstable-2025-08-19";

```suggestion
  version = "0.1.0-unstable-2025-08-19";
```
It must start with a digit

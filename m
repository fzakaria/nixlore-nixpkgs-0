From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.supertonic: init at 1.3.1
Date: Wed, 17 Jun 2026 20:04:43 +0000
Message-ID: <530862.rc3431109133@nixpkgs.nixlore.dev>
In-Reply-To: <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
References: <530862@nixpkgs.nixlore.dev> <530862.patch.4d1b7ff3e0e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530862#discussion_r3431109133
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supertonic/default.nix b/pkgs/development/python-modules/supertonic/default.nix
> @@ -0,0 +1,165 @@
> [...]
> +
> +      The model weights are downloaded from Hugging Face Hub on first use and
> +      are governed by the Open RAIL-M licence rather than the MIT licence that
> +      covers the Python code packaged here.  Pre-fetched weights are available
> +      via passthru.model.
> +    '';
> +    homepage = "https://github.com/supertone-inc/supertonic";
> +    changelog = "https://github.com/supertone-inc/supertonic-py/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/supertone-inc/supertonic-py/releases/tag/${finalAttrs.src.tag}";
```
if you switch to src from github

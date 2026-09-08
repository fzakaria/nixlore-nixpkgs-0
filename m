From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yargen-go: init at 0.1.0
Date: Tue, 08 Sep 2026 13:39:04 +0000
Message-ID: <553129.rc3958488971@nixpkgs.nixlore.dev>
In-Reply-To: <553129.patch.d4680fc13379@nixpkgs.nixlore.dev>
References: <553129@nixpkgs.nixlore.dev> <553129.patch.d4680fc13379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553129#discussion_r3958488971
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yargen-go/package.nix b/pkgs/by-name/ya/yargen-go/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +      samples while filtering out strings that also occur in goodware.
> +      It is a Go rewrite of the original Python yarGen by Florian Roth,
> +      and ships two binaries: yargen (CLI + web UI rule generator) and
> +      yargen-util (goodware database management).
> +    '';
> +    homepage = "https://github.com/Neo23x0/yarGen-Go";
> +    changelog = "https://github.com/Neo23x0/yarGen-Go/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;

upstream does not specify if later GPL versions are allowed, so it defaults to GPL-3-Only
```suggestion
    license = lib.licenses.gpl3Only;
```

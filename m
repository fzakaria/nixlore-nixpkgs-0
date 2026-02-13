From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-aw: init at 0.68.3
Date: Fri, 13 Feb 2026 22:53:41 +0000
Message-ID: <490246.rc2806416514@nixpkgs.nixlore.dev>
In-Reply-To: <490246.patch.2201c7b7c92f@nixpkgs.nixlore.dev>
References: <490246@nixpkgs.nixlore.dev> <490246.patch.2201c7b7c92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490246#discussion_r2806416514
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-aw/package.nix b/pkgs/by-name/gh/gh-aw/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${finalAttrs.version}"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.github.com/gh-aw";

The homepage URL appears to be incorrect. Based on the GitHub repository owner and repo name, this should likely be "https://github.com/github/gh-aw" instead of "https://github.github.com/gh-aw". The URL "github.github.com" suggests a GitHub Pages subdomain which doesn't align with the repository structure.
```suggestion
    homepage = "https://github.com/github/gh-aw";
```

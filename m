From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sourcegit: added missing link category entry 'Development'
Date: Sun, 26 Oct 2025 13:35:13 +0000
Message-ID: <455855.rc2463819307@nixpkgs.nixlore.dev>
In-Reply-To: <455855@nixpkgs.nixlore.dev>
References: <455855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455855#discussion_r2463819307
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
> @@ -79,6 +79,7 @@ buildDotnetModule (finalAttrs: {
>        name = "SourceGit";
>        exec = "SourceGit";
>        icon = "SourceGit";
> +	  categories = ["Development"];

```suggestion
      categories = [ "Development" ];
```

https://github.com/NixOS/nixpkgs/actions/runs/18818604731/job/53690593723?pr=455855

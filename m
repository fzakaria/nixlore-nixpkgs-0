From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] project-graph: init at 3.0.7
Date: Wed, 27 May 2026 15:46:33 +0000
Message-ID: <524799.rc3312003362@nixpkgs.nixlore.dev>
In-Reply-To: <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
References: <524799@nixpkgs.nixlore.dev> <524799.patch.2391734f4f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524799#discussion_r3312003362
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/project-graph/package.nix b/pkgs/by-name/pr/project-graph/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    description = "Node-based visual tool for organizing thoughts and notes";
> +    homepage = "https://graphif.dev";
> +    license = [
> +      lib.licenses.mit
> +      lib.licenses.gpl3Plus
> +    ];
> +    mainProgram = "project-graph";
> +    maintainers = [ lib.maintainers.wduo87391 ];

```suggestion
    maintainers = with lib.maintainers; [ wduo87391 ];
```
better this way (in case someone wants to add themselves maintainers later

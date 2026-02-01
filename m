From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Sun, 01 Feb 2026 14:53:06 +0000
Message-ID: <485846.rc2751326213@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2751326213
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/default.nix b/ci/github-script/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  parentFiles = {
> +    "supportedBranches.js" = ../supportedBranches.js;
> +    "supportedSystems.json" = ../supportedSystems.json;
> +  };
> +in
> +runCommand "typecheck-ci-scripts"
> +  {
> +    nativeBuildInputs = [ nodejs ];

```suggestion
    nativeBuildInputs = [ nodejs_24 ];
```

From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cline: init at 3.0.65
Date: Fri, 02 Oct 2026 10:45:22 +0000
Message-ID: <568905.rc4165010398@nixpkgs.nixlore.dev>
In-Reply-To: <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
References: <568905@nixpkgs.nixlore.dev> <568905.patch.d6b380c5cf7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568905#discussion_r4165010398
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cline/package.nix b/pkgs/by-name/cl/cline/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +    longDescription = ''
> +      Cline is an open-source autonomous AI coding agent that runs inside
> +      your editor or terminal. It reads files, writes code, runs terminal
> +      commands, and fixes errors while keeping you in control through structured
> +      plan-and-act steps.
> +    '';
> +    homepage = "https://cline.bot";
> +    changelog = "https://github.com/cline/cline/blob/main/apps/cli/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/cline/cline/blob/${finalAttrs.src.tag}/apps/cli/CHANGELOG.md";
```

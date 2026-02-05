From: "gerardbosch" <gerardbosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Thu, 05 Feb 2026 00:23:44 +0000
Message-ID: <486700.rc2766516003@nixpkgs.nixlore.dev>
In-Reply-To: <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev> <486700.patch.ca61733a2ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#discussion_r2766516003
X-GitHub-Login: gerardbosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkFlags = [
> +    # requires a fully functional shell environment, generating completions and init scripts neeeds a patch under nix to work at build time
> +    "--skip=init_bash_output"
> +    "--skip=init_zsh_output"
> +  ];
> +
> +  meta = {
> +    description = "Intercepts suspicious URLs, ANSI injection, and pipe-to-shell attacks before they execute";

```suggestion
    description = "Shell security tool that guards against homograph URL attacks, pipe-to-shell exploits, and other command-line threats before they execute";
```

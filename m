From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshp: init at 1.1.4
Date: Mon, 04 May 2026 12:59:29 +0000
Message-ID: <516412.rc3181694558@nixpkgs.nixlore.dev>
In-Reply-To: <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
References: <516412@nixpkgs.nixlore.dev> <516412.patch.5e51996eaa2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516412#discussion_r3181694558
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = ''
> +      Parallel SSH Executor
> +    '';

```suggestion
    description = "Parallel SSH Executor";
```

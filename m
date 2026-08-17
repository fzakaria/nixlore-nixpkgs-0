From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 17 Aug 2026 21:05:06 +0000
Message-ID: <552262.rc3798796233@nixpkgs.nixlore.dev>
In-Reply-To: <552262@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3798796233
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +  meta = {
> +    description = "Terminal-based coding agent with multi-model support";
> +    homepage = "https://omp.sh";
> +    changelog = "https://github.com/can1357/oh-my-pi/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "omp";
> +    maintainers = with lib.maintainers; [ malix ];

```suggestion
    maintainers = with lib.maintainers; [
      malix
      naxdy
    ];
```

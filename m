From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdl-lsp: init at 6.7.1
Date: Sat, 05 Sep 2026 15:55:23 +0000
Message-ID: <560234.rc3941161168@nixpkgs.nixlore.dev>
In-Reply-To: <560234.patch.98693ffa886b@nixpkgs.nixlore.dev>
References: <560234@nixpkgs.nixlore.dev> <560234.patch.98693ffa886b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560234#discussion_r3941161168
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kd/kdl-lsp/package.nix b/pkgs/by-name/kd/kdl-lsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "LSP server for kdl document language";
> +    homepage = "https://github.com/kdl-org/kdl-rs";
> +    changelog = "https://github.com/kdl-org/kdl-rs/blob/kdl-lsp-v${finalAttrs.version}/CHANGELOG.md";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ kpbaks ];

nit:

```suggestion
    maintainers = [ lib.maintainers.kpbaks ];
```

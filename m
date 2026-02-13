From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: init at 0.4.1
Date: Fri, 13 Feb 2026 14:49:28 +0000
Message-ID: <490084.rc2804600370@nixpkgs.nixlore.dev>
In-Reply-To: <490084.patch.7c1b60ffe8ce@nixpkgs.nixlore.dev>
References: <490084@nixpkgs.nixlore.dev> <490084.patch.7c1b60ffe8ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490084#discussion_r2804600370
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildInputs = [
> +    dbus
> +  ];
> +
> +  meta = {
> +    description = "Secure, kernel-enforced sandbox for AI agents, MCP and LLM workloads";
> +    homepage = "https://github.com/always-further/nono";
> +    changelog = "https://github.com/always-further/nono/blob/${finalAttrs.src.rev}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/always-further/nono/blob/v${finalAttrs.version}/CHANGELOG.md";
```
Nit

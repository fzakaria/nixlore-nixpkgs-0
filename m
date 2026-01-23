From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: init at unstable-2025-01-21
Date: Fri, 23 Jan 2026 19:15:07 +0000
Message-ID: <483141.rc2722502853@nixpkgs.nixlore.dev>
In-Reply-To: <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
References: <483141@nixpkgs.nixlore.dev> <483141.patch.20c34f99dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483141#discussion_r2722502853
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +          cp "$header" "$target"
> +        done
> +
> +        runHook postInstall
> +      '';
> +  };
> +  meta = {
> +    description = "XLA (Accelerated Linear Algebra) - A machine learning compiler for GPUs, CPUs, and ML accelerators";

```suggestion
    description = "Machine learning compiler for GPUs, CPUs, and ML accelerators";
```

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Mon, 02 Feb 2026 12:07:16 +0000
Message-ID: <458881.rc2754019958@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.815d4e1f457e@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.815d4e1f457e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2754019958
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-audit-hook.sh b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
> @@ -0,0 +1,55 @@
> [...]
> +      fi
> +    fi
> +
> +    echo "Finished cargoAuditHook"
> +}
> +
> +if [[ ! -v runCargoAudit ]]; then
> +  postInstall+=cargoAuditHook

```suggestion
  postInstall+=(cargoAuditHook)
```

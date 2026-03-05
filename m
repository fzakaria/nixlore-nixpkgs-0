From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Thu, 05 Mar 2026 19:08:24 +0000
Message-ID: <458881.rc2891700964@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2754019958@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2754019958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2891700964
X-GitHub-Login: RossSmyth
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

Good catch.

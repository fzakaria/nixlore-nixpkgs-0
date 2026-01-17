From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sat, 17 Jan 2026 00:00:23 +0000
Message-ID: <458881.rc2700355859@nixpkgs.nixlore.dev>
In-Reply-To: <458881.rc2678263501@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.rc2678263501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r2700355859
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-audit-hook.sh b/pkgs/build-support/rust/hooks/cargo-audit-hook.sh
> @@ -0,0 +1,53 @@
> [...]
> +      "--no-fetch"
> +      # Output a json report
> +      "--json"
> +      # Only look at the OS and CPU arch we are building for
> +      "--target-os" "@os@"
> +      "--target-arch" "@arch@"
> +      # Use the Nixpkgs database
> +      "--db" "@auditDatabase"

Good catch

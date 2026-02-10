From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shh: 2025.11.3 -> 2026.1.27
Date: Tue, 10 Feb 2026 19:15:07 +0000
Message-ID: <484362.rc2789769989@nixpkgs.nixlore.dev>
In-Reply-To: <484362.patch.0c8f76d0d892@nixpkgs.nixlore.dev>
References: <484362@nixpkgs.nixlore.dev> <484362.patch.0c8f76d0d892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484362#discussion_r2789769989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shh/fix_run_checks.patch b/pkgs/by-name/sh/shh/fix_run_checks.patch
> @@ -115,33 +115,32 @@ index cf20ea0..ab9f389 100644
> [...]
>               BoxPredicate::new(predicate::str::contains("ProtectHome=").not())
> -@@ -369,7 +370,7 @@ fn run_ss() {
> +@@ -362,7 +363,6 @@ fn run_ss() {
>           .stdout(predicate::str::contains("ProtectKernelModules=true\n").count(1))
>           .stdout(predicate::str::contains("ProtectKernelLogs=true\n").count(1))
>           .stdout(predicate::str::contains("ProtectControlGroups=true\n").count(1))
>  -        .stdout(predicate::str::contains("ProtectProc=").not())
> -+        //.stdout(predicate::str::contains("ProtectProc=").not())

We prefer to remove the line entirely instead of commenting

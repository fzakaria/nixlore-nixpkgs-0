From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 16:28:27 +0000
Message-ID: <539853.rc3553217538@nixpkgs.nixlore.dev>
In-Reply-To: <539853.patch.8a597f5ae61c@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.patch.8a597f5ae61c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3553217538
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/redirects.json b/doc/redirects.json
> @@ -2920,8 +2920,8 @@
>    "setup-hook-mpi-check": [
>      "index.html#setup-hook-mpi-check"
>    ],
> -  "setup-hook-omp-check": [
> -    "index.html#setup-hook-omp-check"
> +  "setup-hook-check-phase-thread-limit": [
> +    "index.html#setup-hook-check-phase-thread-limit"

The old anchor should also link to the new one, for completeness.

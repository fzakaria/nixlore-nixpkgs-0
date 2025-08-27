From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] scx.full: 1.0.14 -> 1.0.15
Date: Wed, 27 Aug 2025 10:06:12 +0000
Message-ID: <437169.rc2303479148@nixpkgs.nixlore.dev>
In-Reply-To: <437169.rc2303470459@nixpkgs.nixlore.dev>
References: <437169@nixpkgs.nixlore.dev> <437169.rc2303470459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437169#discussion_r2303479148
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scx/default.nix b/nixos/tests/scx/default.nix
> @@ -12,7 +12,6 @@
>  
>      specialisation = {
>        bpfland.configuration.services.scx.scheduler = "scx_bpfland";
> -      central.configuration.services.scx.scheduler = "scx_central";

Yes, my bad. I dropped the test for central since it doesn't work with our build. Also, it isn't listed as production-ready in the [README](https://github.com/sched-ext/scx/tree/main/scheds/c#scx_central).

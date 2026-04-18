From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agentop: init at 0.1.2
Date: Sat, 18 Apr 2026 02:50:34 +0000
Message-ID: <509351.rc3104347434@nixpkgs.nixlore.dev>
In-Reply-To: <509351.patch.f2cab930b30c@nixpkgs.nixlore.dev>
References: <509351@nixpkgs.nixlore.dev> <509351.patch.f2cab930b30c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509351#discussion_r3104347434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agentop/package.nix b/pkgs/by-name/ag/agentop/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X github.com/agentop-dev/agentop/cmd.Version=${version}"
> +  ];
> +
> +  meta = {
> +    description = "Terminal dashboard for AI coding assistant sessions — token usage, cost, and cache efficiency";
> +    homepage = "https://github.com/mohitmishra786/agentop";

nixpkgs is not an incubator for projects and since this is your own project that is just 2 weeks old and has 2 star on GitHub, I need to decline it. We encourage you to add a flake.nix to your repo to make it still easy to access for nix users.

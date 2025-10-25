From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nebula-lighthouse-service: init at 2.0.0
Date: Sat, 25 Oct 2025 01:40:21 +0000
Message-ID: <454855.rc2462337499@nixpkgs.nixlore.dev>
In-Reply-To: <454855.patch.8f7faf939af0@nixpkgs.nixlore.dev>
References: <454855@nixpkgs.nixlore.dev> <454855.patch.8f7faf939af0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454855#discussion_r2462337499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nebula-lighthouse-service/package.nix b/pkgs/by-name/ne/nebula-lighthouse-service/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  passthru.tests = {
> +    nebula-lighthouse-service = nixosTests.nebula-lighthouse-service;
> +  };
> +
> +  meta = {
> +    description = "This server is a public Nebula VPN Lighthouse Service. You can use it in case you don’t have a publicly accessible server to run your own Nebula Lighthouse";

```suggestion
    description = "Public Nebula VPN Lighthouse Service, you can use it in case you don’t have a publicly accessible server to run your own Nebula Lighthouse";
```

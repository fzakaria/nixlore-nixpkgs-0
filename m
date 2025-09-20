From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openapi2proto: init at 0.2.2
Date: Sat, 20 Sep 2025 05:32:08 +0000
Message-ID: <444462.rc2365334728@nixpkgs.nixlore.dev>
In-Reply-To: <444462.patch.bc44bd736927@nixpkgs.nixlore.dev>
References: <444462@nixpkgs.nixlore.dev> <444462.patch.bc44bd736927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444462#discussion_r2365334728
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openapi2proto/package.nix b/pkgs/by-name/op/openapi2proto/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tool for generating Protobuf v3 schema and gRPC service definitions from OpenAPI/Swagger specifications.";
> +    homepage = "https://github.com/NYTimes/openapi2proto";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ connerohnesorge ];

```suggestion
    maintainers = with lib.maintainers; [ connerohnesorge ];
```

From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc-health-probe: Init grpc-health-probe at 0.4.39
Date: Tue, 12 Aug 2025 07:59:19 +0000
Message-ID: <433020.rc2269027601@nixpkgs.nixlore.dev>
In-Reply-To: <433020.patch.1fb6c9a27802@nixpkgs.nixlore.dev>
References: <433020@nixpkgs.nixlore.dev> <433020.patch.1fb6c9a27802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433020#discussion_r2269027601
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command-line tool to perform health-checks for gRPC applications";
> +    homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ sebimarkgraf ];

```suggestion
  meta = {
    description = "A command-line tool to perform health-checks for gRPC applications";
    homepage = "https://github.com/grpc-ecosystem/grpc-health-probe";
    license = lib.licenses.asl20;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ sebimarkgraf ];
```
with lib; is outdate

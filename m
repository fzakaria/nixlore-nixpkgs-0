From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Thu, 10 Sep 2026 13:47:53 +0000
Message-ID: <561044.rc3979738548@nixpkgs.nixlore.dev>
In-Reply-To: <561044.patch.250ff65d5d64@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev> <561044.patch.250ff65d5d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#discussion_r3979738548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zitadel/console.nix b/pkgs/by-name/zi/zitadel/console.nix
> @@ -1,23 +1,25 @@
> [...]
>    protoc-gen-grpc-web,
>    protoc-gen-js,
>  }:
>  
>  let
> -  protobufGenerated = generateProtobufCode {
> +  # console: `buf generate ../proto --include-imports --include-wkt`
> +  # (console/project.json: generate)

What does this comment mean?

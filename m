From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logic2-automation: init at 1.0.11
Date: Sat, 13 Jun 2026 21:21:02 +0000
Message-ID: <512633.rc3408624266@nixpkgs.nixlore.dev>
In-Reply-To: <512633.patch.9b4856af471d@nixpkgs.nixlore.dev>
References: <512633@nixpkgs.nixlore.dev> <512633.patch.9b4856af471d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512633#discussion_r3408624266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logic2-automation/default.nix b/pkgs/development/python-modules/logic2-automation/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  dependencies = [
> +    grpcio
> +    grpcio-tools
> +    protobuf
> +  ];
> +
> +  # Tests require the unfree saleae-logic-2 package, plus gRPC server
> +  # This is very hard to package so it's skipped for now

```suggestion
  # Tests require the unfree saleae-logic-2 package, plus gRPC server which is not packaged, yet.
```

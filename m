From: "sebimarkgraf" <sebimarkgraf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc-health-probe: Init grpc-health-probe at 0.4.39
Date: Tue, 12 Aug 2025 08:15:04 +0000
Message-ID: <433020.rc2269066527@nixpkgs.nixlore.dev>
In-Reply-To: <433020.rc2269029478@nixpkgs.nixlore.dev>
References: <433020@nixpkgs.nixlore.dev> <433020.rc2269029478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433020#discussion_r2269066527
X-GitHub-Login: sebimarkgraf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grpc-health-probe/package.nix b/pkgs/by-name/gr/grpc-health-probe/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +  vendorHash = "sha256-c2RZ7ov/hMBI7QD1HnTLAmPWUdqOKt0Zo74QU9OdXBU=";
> +
> +  # Dependencies for building
> +  nativeBuildInputs = [
> +    go
> +    git
> +  ];

Removed them from nativeBuildInputs and from the inputs.
Build still works 👍

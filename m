From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcp: init at 0.22.8
Date: Sat, 28 Feb 2026 22:17:33 +0000
Message-ID: <495264.rc2867962587@nixpkgs.nixlore.dev>
In-Reply-To: <495264.patch.546ba5562496@nixpkgs.nixlore.dev>
References: <495264@nixpkgs.nixlore.dev> <495264.patch.546ba5562496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495264#discussion_r2867962587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcp/package.nix b/pkgs/by-name/dc/dcp/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    bash
> +    git
> +    protobuf
> +    protoc-gen-go
> +    protoc-gen-go-grpc
> +    kubernetes-controller-tools
> +    installShellFiles
> +    writableTmpDirAsHomeHook

Do we need them in the environment or are they just used in preBuild? If the later, than they do not need to be here.

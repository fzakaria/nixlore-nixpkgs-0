From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcp: init at 0.22.8
Date: Sun, 01 Mar 2026 13:29:32 +0000
Message-ID: <495264.rc2869049005@nixpkgs.nixlore.dev>
In-Reply-To: <495264.rc2867962587@nixpkgs.nixlore.dev>
References: <495264@nixpkgs.nixlore.dev> <495264.rc2867962587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495264#discussion_r2869049005
X-GitHub-Login: schonfinkel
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

Fixed, I only left the `proto` ones and the hooks.

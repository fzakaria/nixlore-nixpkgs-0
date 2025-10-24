From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaitai-struct-cpp-stl-runtime: init at 0.11
Date: Fri, 24 Oct 2025 01:50:28 +0000
Message-ID: <454243.rc2458347382@nixpkgs.nixlore.dev>
In-Reply-To: <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
References: <454243@nixpkgs.nixlore.dev> <454243.patch.3488184ee710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454243#discussion_r2458347382
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix b/pkgs/by-name/ka/kaitai-struct-cpp-stl-runtime/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kaitai-io";
> +    repo = "kaitai_struct_cpp_stl_runtime";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-2glGPf08bkzvnkLpQIaG2qiy/yO+bZ14hjIaCKou2vU=";
> +  };
> +
> +  doCheck = true;

Would be good to have `strictDeps = true;`. And you may have to move `zlib` to `buildInputs`

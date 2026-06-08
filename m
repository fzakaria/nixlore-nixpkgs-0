From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 20:35:11 +0000
Message-ID: <525997.rc3376187367@nixpkgs.nixlore.dev>
In-Reply-To: <525997.rc3373904053@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.rc3373904053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376187367
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fdp-scan/default.nix b/pkgs/development/python-modules/fdp-scan/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  pythonImportsCheck = [ "fdp_scan_lib" ];
> +
> +  meta = {
> +    description = "Rust extension for scanning binaries for embedded protobuf FileDescriptorProto blobs";
> +    homepage = "https://github.com/ThalesGroup/prototools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ douzebis ];
> +  };

Fixed. Added meta.platforms = lib.platforms.unix; to fdp-scan.

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quill, quill-qr: fix packages and update quill to 0.5.4
Date: Sun, 19 Apr 2026 09:30:11 +0000
Message-ID: <503620.rc3106577686@nixpkgs.nixlore.dev>
In-Reply-To: <503620.patch.27d152aa135c@nixpkgs.nixlore.dev>
References: <503620@nixpkgs.nixlore.dev> <503620.patch.27d152aa135c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503620#discussion_r3106577686
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quill/package.nix b/pkgs/by-name/qu/quill/package.nix
> @@ -36,15 +37,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>      export OPENSSL_DIR=${openssl.dev}
>      export OPENSSL_LIB_DIR=${lib.getLib openssl}/lib
>    '';
>  
> -  cargoHash = "sha256-rpsbQYA6RBYSo2g+YhYG02CYlboRQvIwMqPAybayCOs=";
> +  cargoHash = "sha256-oV+0yP2EHTjiCb3LK8xAp+8jPZs6m5J7EdFFNDlYujA=";
>  
>    nativeBuildInputs = [

Last I checked it was possible to remove `protobuf` and `openssl` from the build inputs (#371453). Is that still possible?

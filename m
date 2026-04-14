From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ramalama: 0.17.1 -> 0.18.0
Date: Tue, 14 Apr 2026 17:12:26 +0000
Message-ID: <504234.rc3081197472@nixpkgs.nixlore.dev>
In-Reply-To: <504234.patch.3af49c40ccf9@nixpkgs.nixlore.dev>
References: <504234@nixpkgs.nixlore.dev> <504234.patch.3af49c40ccf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504234#discussion_r3081197472
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
> @@ -42,6 +43,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      go-md2man
>    ];
>  
> +  patches = [
> +    # fix darwin tests: https://github.com/containers/ramalama/pull/2567
> +    (fetchpatch {
> +      url = "https://github.com/containers/ramalama/commit/05f9a2272f75b6011bd18fb971fe4bef102de195.patch";

it seems https://github.com/containers/ramalama/commit/2b51b749b706261a5f704b4d785dbd45447b14b6 is what got merged, can you switch to it?

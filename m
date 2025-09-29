From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy: init at 1.62.0
Date: Mon, 29 Sep 2025 16:37:16 +0000
Message-ID: <447158.rc2388586028@nixpkgs.nixlore.dev>
In-Reply-To: <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
References: <447158@nixpkgs.nixlore.dev> <447158.patch.148b4a29474b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447158#discussion_r2388586028
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      provides commands to build, validate, and generate code from Smithy models.
> +    '';
> +    homepage = "https://smithy.io/";
> +    changelog = "https://github.com/smithy-lang/smithy/releases/tag/${version}";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ szympajka ];
> +    platforms = platforms.linux ++ platforms.darwin;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

It's also bytecode as well (jar files)

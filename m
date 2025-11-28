From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magika-cli: init at 1.0.1
Date: Fri, 28 Nov 2025 18:00:50 +0000
Message-ID: <462668.rc2572250141@nixpkgs.nixlore.dev>
In-Reply-To: <462668.patch.f94858a3696d@nixpkgs.nixlore.dev>
References: <462668@nixpkgs.nixlore.dev> <462668.patch.f94858a3696d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462668#discussion_r2572250141
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magika-cli/package.nix b/pkgs/by-name/ma/magika-cli/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    OPENSSL_NO_VENDOR = "true";
> +  };
> +
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  versionCheckProgramArg = "--version";

#463218 has been merged, however, it is not yet available in the master branch. I can remove this flag in the next manual package update if necessary.

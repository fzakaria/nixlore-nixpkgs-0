From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 02 Nov 2025 18:37:24 +0000
Message-ID: <452082.rc2484947698@nixpkgs.nixlore.dev>
In-Reply-To: <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2484947698
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvrs/package.nix b/pkgs/by-name/nv/nvrs/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +      --skip 'api::gitea::request_test' \
> +      --skip 'api::github::request_test' \
> +      --skip 'api::gitlab::request_test' \
> +      --skip 'api::regex::request_test'
> +
> +    runHook postCheck
> +  '';
> +

```suggestion

  passthru.update-script = nix-update-script { };

```
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates, should work with this package

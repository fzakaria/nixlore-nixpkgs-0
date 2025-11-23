From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvrs: init at 0.1.9
Date: Sun, 23 Nov 2025 01:00:11 +0000
Message-ID: <452082.rc2553614546@nixpkgs.nixlore.dev>
In-Reply-To: <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev> <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082#discussion_r2553614546
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvrs/package.nix b/pkgs/by-name/nv/nvrs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +      --skip 'api::crates_io::request_test' \
> +      --skip 'api::gitea::request_test' \
> +      --skip 'api::github::request_test' \
> +      --skip 'api::gitlab::request_test' \
> +      --skip 'api::regex::request_test'
> +
> +    runHook postCheck
> +  '';

Please use the default cargo check phase https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-check-hook.sh

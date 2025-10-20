From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: init at 0.8.1-unstable-2023-08-22
Date: Mon, 20 Oct 2025 09:51:29 +0000
Message-ID: <453374.rc2444466667@nixpkgs.nixlore.dev>
In-Reply-To: <453374.rc2442804661@nixpkgs.nixlore.dev>
References: <453374@nixpkgs.nixlore.dev> <453374.rc2442804661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453374#discussion_r2444466667
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openconnect-sso/package.nix b/pkgs/by-name/op/openconnect-sso/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  pythonRelaxDeps = [
> +    "keyring"
> +  ];
> +
> +  propagatedBuildInputs = [ openconnect ];
> +
> +  meta = {
> +    changelog = "https://github.com/vlaci/openconnect-sso/blob/master/CHANGELOG.md";

done

From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: init at 0.8.1-unstable-2023-08-22
Date: Sun, 19 Oct 2025 15:45:51 +0000
Message-ID: <453374.rc2443370691@nixpkgs.nixlore.dev>
In-Reply-To: <453374.rc2442804661@nixpkgs.nixlore.dev>
References: <453374@nixpkgs.nixlore.dev> <453374.rc2442804661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453374#discussion_r2443370691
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

That's not a recursive set. I will add that later

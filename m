From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python312 packages.merge-args init
Date: Wed, 13 Aug 2025 02:39:49 +0000
Message-ID: <433142.rc2271933207@nixpkgs.nixlore.dev>
In-Reply-To: <433142.patch.2cf26053204f@nixpkgs.nixlore.dev>
References: <433142@nixpkgs.nixlore.dev> <433142.patch.2cf26053204f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433142#discussion_r2271933207
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/merge-args/default.nix b/pkgs/development/python-modules/merge-args/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "merge_args" ];
> +
> +  meta = {
> +    description = "Merge signatures of two functions with Advanced Python Hackery";
> +    homepage = "https://github.com/Kwpolska/merge_args";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ ];

There is already too many package in nixpkgs that are missing a maintainer. It would be great if you could add yourself as a maintainer

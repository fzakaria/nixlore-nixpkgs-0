From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Mon, 31 Aug 2026 12:44:52 +0000
Message-ID: <498415.rc3894558371@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r3894558371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  optional-dependencies = {
> +    all = [
> +      imagecodecs
> +      matplotlib
> +      tifffile
> +    ];
> +  };
> +

```suggestion

  # has no tests
  doCheck = false;

```

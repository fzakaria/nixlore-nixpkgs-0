From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpgme2: init at 2.0.1; gpgmepp, gpgmepy: init at 2.0.0
Date: Sat, 06 Sep 2025 13:33:28 +0000
Message-ID: <434821.rc2327411537@nixpkgs.nixlore.dev>
In-Reply-To: <434821.patch.a02eb9490884@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev> <434821.patch.a02eb9490884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821#discussion_r2327411537
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpgmepy/default.nix b/pkgs/development/python-modules/gpgmepy/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  pname = "gpgmepy";
> +  version = "2.0.0";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "gpg";
> +    repo = "gpgmepy";
> +    rev = "gpgmepy-${finalAttrs.version}";

```suggestion
    tag = "gpgmepy-${finalAttrs.version}";
```

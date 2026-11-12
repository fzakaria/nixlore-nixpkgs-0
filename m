From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mailmerge: init at 2.3.0
Date: Thu, 12 Nov 2026 19:46:45 +0000
Message-ID: <584653.rc4555502217@nixpkgs.nixlore.dev>
In-Reply-To: <584653.patch.44b795560360@nixpkgs.nixlore.dev>
References: <584653@nixpkgs.nixlore.dev> <584653.patch.44b795560360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584653#discussion_r4555502217
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailmerge/default.nix b/pkgs/development/python-modules/mailmerge/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "mailmerge";
> +  version = "2.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "awdeorio";
> +    repo = "mailmerge";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
is generally safer (see https://github.com/mweinelt/branch-tag-confusion)

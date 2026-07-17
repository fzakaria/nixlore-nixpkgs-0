From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] porting-advisor-for-graviton: init at 1.1.1
Date: Fri, 17 Jul 2026 14:15:48 +0000
Message-ID: <542937.rc3603810780@nixpkgs.nixlore.dev>
In-Reply-To: <542937.patch.accb9be43e22@nixpkgs.nixlore.dev>
References: <542937@nixpkgs.nixlore.dev> <542937.patch.accb9be43e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542937#discussion_r3603810780
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porting-advisor-for-graviton/package.nix b/pkgs/by-name/po/porting-advisor-for-graviton/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "porting-advisor-for-graviton";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

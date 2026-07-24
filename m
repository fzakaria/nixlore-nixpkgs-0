From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turnstile: init at 0.1.11
Date: Fri, 24 Jul 2026 05:15:34 +0000
Message-ID: <544378.rc3643069217@nixpkgs.nixlore.dev>
In-Reply-To: <544378.patch.f31ae362f310@nixpkgs.nixlore.dev>
References: <544378@nixpkgs.nixlore.dev> <544378.patch.f31ae362f310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544378#discussion_r3643069217
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turnstile/package.nix b/pkgs/by-name/tu/turnstile/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "v0.1.11";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "chimera-linux";
> +    repo = "turnstile";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

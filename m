From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logsonic: init at 1.4.0
Date: Sat, 13 Jun 2026 12:51:59 +0000
Message-ID: <526824.rc3407977721@nixpkgs.nixlore.dev>
In-Reply-To: <526824.patch.26afcb8656f4@nixpkgs.nixlore.dev>
References: <526824@nixpkgs.nixlore.dev> <526824.patch.26afcb8656f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526824#discussion_r3407977721
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logsonic/package.nix b/pkgs/by-name/lo/logsonic/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +    strictDeps = true;
> +
> +    src = fetchFromGitHub {
> +      owner = "logsonic";
> +      repo = "logsonic";
> +      tag = "v${finalAttrs.version}";
> +      hash = source.hash;

```suggestion
      inherit (source) hash;
```

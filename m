From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 01 Nov 2026 00:44:25 +0000
Message-ID: <581545.rc4433885573@nixpkgs.nixlore.dev>
In-Reply-To: <581545.r5725639213@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev> <581545.r5725639213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#discussion_r4433885573
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc-prefixed/package.nix b/pkgs/by-name/aw/aws-lc-prefixed/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  aws-lc,
> +}:
> +
> +aws-lc.override {
> +  symbolPrefix = "nixpkgs";

```suggestion
  symbolPrefix = "AWS_LC";
```
[optional] very nit but i think semantically this has to do more with the fact that it's aws-lc (as opposed to openssl or boringssl) rather than the fact that its nixpkgs

From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirstat-rs: init at 0.3.7
Date: Thu, 24 Sep 2026 12:06:46 +0000
Message-ID: <566482.rc4093390011@nixpkgs.nixlore.dev>
In-Reply-To: <566482.patch.8812395d93f6@nixpkgs.nixlore.dev>
References: <566482@nixpkgs.nixlore.dev> <566482.patch.8812395d93f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566482#discussion_r4093390011
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirstat-rs/package.nix b/pkgs/by-name/di/dirstat-rs/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "0.3.7";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "scullionw";
> +    repo = "dirstat-rs";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
Since there is a tag, we might as well use it as one.

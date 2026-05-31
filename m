From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losange: init at 0.10.1
Date: Sun, 31 May 2026 11:29:34 +0000
Message-ID: <526191.rc3330134946@nixpkgs.nixlore.dev>
In-Reply-To: <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
References: <526191@nixpkgs.nixlore.dev> <526191.patch.8b0c0e7afe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526191#discussion_r3330134946
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losange/package.nix b/pkgs/by-name/lo/losange/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  version = "0.10.1";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "tymmesyde";
> +    repo = "losange";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

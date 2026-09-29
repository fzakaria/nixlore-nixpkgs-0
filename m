From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjuice: init at 1.7.3
Date: Tue, 29 Sep 2026 21:27:32 +0000
Message-ID: <568371.rc4138504627@nixpkgs.nixlore.dev>
In-Reply-To: <568371.patch.72f58cfa7774@nixpkgs.nixlore.dev>
References: <568371@nixpkgs.nixlore.dev> <568371.patch.72f58cfa7774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568371#discussion_r4138504627
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "libjuice";
> +  version = "1.7.3";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "paullouisageneau";
> +    repo = "libjuice";
> +    tag = "v" + finalAttrs.version;

```suggestion
    tag = "v${finalAttrs.version}";
```
This is the usual way to create a string containing the version- I've never considered why, but it's maybe slightly more readable.

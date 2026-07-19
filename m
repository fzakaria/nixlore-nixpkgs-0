From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aeroflare: init at 1.11.0
Date: Sun, 19 Jul 2026 22:42:42 +0000
Message-ID: <543567.rc3611491728@nixpkgs.nixlore.dev>
In-Reply-To: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev> <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567#discussion_r3611491728
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "aeroflare";
> +  version = "1.11.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "itzemoji";
> +    repo = "aeroflare";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

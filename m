From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caelestia-shell, caelestia-cli: init at 2.3.0
Date: Fri, 14 Aug 2026 14:16:16 +0000
Message-ID: <552624.rc3784465416@nixpkgs.nixlore.dev>
In-Reply-To: <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
References: <552624@nixpkgs.nixlore.dev> <552624.patch.3ae3aa0d37d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552624#discussion_r3784465416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caelestia-cli/package.nix b/pkgs/by-name/ca/caelestia-cli/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pname = "caelestia-cli";
> +  __structuredAttrs = true;
> +  version = "1.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "caelestia-dots";
> +    repo = "cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

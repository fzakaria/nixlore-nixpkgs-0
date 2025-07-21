From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icecream-sundae: init at v1.1.0
Date: Mon, 21 Jul 2025 02:36:50 +0000
Message-ID: <426953.rc2218087575@nixpkgs.nixlore.dev>
In-Reply-To: <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
References: <426953@nixpkgs.nixlore.dev> <426953.patch.d96642705c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426953#discussion_r2218087575
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icecream-sundae/package.nix b/pkgs/by-name/ic/icecream-sundae/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "icecream-sundae";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "JPEWdev";
> +    repo = "icecream-sundae";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-XFDVkPRwjbJa79lLMeMN78uuHGQRJ8rH10dKipCDjM8=";

```suggestion
    hash = "sha256-XFDVkPRwjbJa79lLMeMN78uuHGQRJ8rH10dKipCDjM8=";
```

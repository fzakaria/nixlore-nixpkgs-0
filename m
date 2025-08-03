From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ip2asn: init at 0.1.2
Date: Sun, 03 Aug 2025 16:56:21 +0000
Message-ID: <430592.rc2250049045@nixpkgs.nixlore.dev>
In-Reply-To: <430592.patch.0162d1179e02@nixpkgs.nixlore.dev>
References: <430592@nixpkgs.nixlore.dev> <430592.patch.0162d1179e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430592#discussion_r2250049045
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ip2asn/package.nix b/pkgs/by-name/ip/ip2asn/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ip2asn";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "x123";
> +    repo = "ip2asn";
> +    tag = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```

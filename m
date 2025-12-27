From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] srt-xtransmit: init at 0.2.0
Date: Sat, 27 Dec 2025 15:14:40 +0000
Message-ID: <473609.rc2649183855@nixpkgs.nixlore.dev>
In-Reply-To: <473609.patch.ca83eeea5f27@nixpkgs.nixlore.dev>
References: <473609@nixpkgs.nixlore.dev> <473609.patch.ca83eeea5f27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473609#discussion_r2649183855
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srt-xtransmit/package.nix b/pkgs/by-name/sr/srt-xtransmit/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "srt-xtransmit";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "maxsharabayko";
> +    repo = "srt-xtransmit";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] webcamize: init at 2.0.1
Date: Thu, 11 Dec 2025 23:55:07 +0000
Message-ID: <466081.rc2612424524@nixpkgs.nixlore.dev>
In-Reply-To: <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
References: <466081@nixpkgs.nixlore.dev> <466081.patch.dbee94c36d52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081#discussion_r2612424524
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcamize/package.nix b/pkgs/by-name/we/webcamize/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "webcamize";
> +  version = "2.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "cowtoolz";
> +    repo = "webcamize";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

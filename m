From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code: init at 0.0.5
Date: Tue, 05 Aug 2025 09:33:54 +0000
Message-ID: <431126.rc2253720455@nixpkgs.nixlore.dev>
In-Reply-To: <431126.patch.dd323d2bfe9a@nixpkgs.nixlore.dev>
References: <431126@nixpkgs.nixlore.dev> <431126.patch.dd323d2bfe9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431126#discussion_r2253720455
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "qwen-code";
> +  version = "0.0.5-nightly.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "QwenLM";
> +    repo = "qwen-code";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

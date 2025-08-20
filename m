From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enpass-cli: init at 1.6.5
Date: Wed, 20 Aug 2025 16:26:42 +0000
Message-ID: <435281.rc2288689583@nixpkgs.nixlore.dev>
In-Reply-To: <435281.patch.fc5f4f8247d6@nixpkgs.nixlore.dev>
References: <435281@nixpkgs.nixlore.dev> <435281.patch.fc5f4f8247d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435281#discussion_r2288689583
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enpass-cli/package.nix b/pkgs/by-name/en/enpass-cli/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGoModule rec {
> +  pname = "enpass-cli";
> +  version = "1.6.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "HazCod";
> +    repo = "enpass-cli";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

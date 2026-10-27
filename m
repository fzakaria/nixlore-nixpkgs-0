From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zai-sdk: init at 0.2.2
Date: Tue, 27 Oct 2026 20:23:01 +0000
Message-ID: <490140.rc4393713356@nixpkgs.nixlore.dev>
In-Reply-To: <490140.patch.ee107579f050@nixpkgs.nixlore.dev>
References: <490140@nixpkgs.nixlore.dev> <490140.patch.ee107579f050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490140#discussion_r4393713356
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zai-sdk/default.nix b/pkgs/development/python-modules/zai-sdk/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +buildPythonPackage (finalAttrs: {
> +  pname = "zai-sdk";
> +  version = "0.2.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "zai-org";
> +    repo = "z-ai-sdk-python";

[zai-org/z-ai-sdk-python](https://github.com/zai-org/z-ai-sdk-python) return 404.

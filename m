From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.crewai: init at 0.175.0
Date: Tue, 02 Sep 2025 10:12:34 +0000
Message-ID: <439443.rc2315616355@nixpkgs.nixlore.dev>
In-Reply-To: <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
References: <439443@nixpkgs.nixlore.dev> <439443.patch.20f113f1b194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439443#discussion_r2315616355
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crewai/default.nix b/pkgs/development/python-modules/crewai/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +  python-dotenv,
> +  pyvis,
> +  qdrant-client,
> +  regex,
> +  tokenizers,
> +  tomli,
> +  tomli-w,
> +  uv,

```suggestion
  uv,
  
  # tests
  pytestCheckHook,
  versionCheckHook,
  writableTmpDirAsHomeHook,
```

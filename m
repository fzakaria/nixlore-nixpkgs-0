From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-statsmodels: init at 1.3.13
Date: Tue, 30 Jun 2026 06:27:56 +0000
Message-ID: <495154.rc3496608838@nixpkgs.nixlore.dev>
In-Reply-To: <495154.patch.0f73a5fd9aa3@nixpkgs.nixlore.dev>
References: <495154@nixpkgs.nixlore.dev> <495154.patch.0f73a5fd9aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495154#discussion_r3496608838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpmml-statsmodels/package.nix b/pkgs/by-name/jp/jpmml-statsmodels/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jpmml";
> +    repo = "jpmml-statsmodels";
> +    tag = version;
> +    hash = "sha256-gI6pl3kFbCSRzGiZSS+NbTwhQPwwqZcJ7SQUw6NlZBI=";
> +  };
> +
> +  mvnHash = "sha256-2t32hvO6NOaojWJFzczO+BxvVvW0ljbHwYRqCbpJKEc=";

```suggestion
  mvnHash = "sha256-4ia8fIvuVqAwLVcf2BoylHZ0ny0Im3RYnQnaGIZjdxo=";
```

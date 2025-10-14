From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-gen-files: init at 0.5.0
Date: Tue, 14 Oct 2025 00:45:27 +0000
Message-ID: <451706.rc2427632901@nixpkgs.nixlore.dev>
In-Reply-To: <451706.patch.0778c9581dd6@nixpkgs.nixlore.dev>
References: <451706@nixpkgs.nixlore.dev> <451706.patch.0778c9581dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451706#discussion_r2427632901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-gen-files/default.nix b/pkgs/development/python-modules/mkdocs-gen-files/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    pytest-golden
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mkdocs_gen_files"
> +  ];
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/oprypin/mkdocs-gen-files/releases/tag/${src.tag}";
```

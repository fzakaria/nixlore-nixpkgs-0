From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jujutsu: build offline documentation
Date: Sun, 11 Oct 2026 21:22:41 +0000
Message-ID: <515917.rc4243277591@nixpkgs.nixlore.dev>
In-Reply-To: <515917.rc4243196675@nixpkgs.nixlore.dev>
References: <515917@nixpkgs.nixlore.dev> <515917.rc4243196675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515917#discussion_r4243277591
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mdx-breakless-lists/default.nix b/pkgs/development/python-modules/mdx-breakless-lists/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pythonImportsCheck = [ "mdx_breakless_lists" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  enabledTestPaths = [ "mdx_breakless_lists/tests.py" ];
> +
> +  meta = {
> +    description = "Extension for Python-Markdown that allows lists without requiring a line break above them";

Added.

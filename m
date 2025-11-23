From: "Futarimiti" <Futarimiti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.streamlit-searchbox: init at 0.1.23
Date: Sun, 23 Nov 2025 14:34:24 +0000
Message-ID: <462781.rc2554120393@nixpkgs.nixlore.dev>
In-Reply-To: <462781.rc2554106241@nixpkgs.nixlore.dev>
References: <462781@nixpkgs.nixlore.dev> <462781.rc2554106241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462781#discussion_r2554120393
X-GitHub-Login: Futarimiti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streamlit-searchbox/default.nix b/pkgs/development/python-modules/streamlit-searchbox/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  dependencies = [ streamlit ];
> +

Probably also need to add `pytestCheckHook` at top; I'll rebase shortly.

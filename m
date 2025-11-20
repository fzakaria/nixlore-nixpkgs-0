From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 20:26:57 +0000
Message-ID: <461021.rc2547571094@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2545866877@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2545866877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2547571094
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-classic/default.nix b/pkgs/development/python-modules/langchain-classic/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  responses,
> +  syrupy,
> +  toml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "langchain-classic";
> +  version = "1.0.0";

Good catch.

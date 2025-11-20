From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.{langchain,langgraph}-*: updates and build fixes
Date: Thu, 20 Nov 2025 12:00:23 +0000
Message-ID: <461021.rc2545749677@nixpkgs.nixlore.dev>
In-Reply-To: <461021.rc2545745398@nixpkgs.nixlore.dev>
References: <461021@nixpkgs.nixlore.dev> <461021.rc2545745398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461021#discussion_r2545749677
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
> @@ -75,6 +76,7 @@ buildPythonPackage rec {
>      dataclasses-json
>      httpx-sse
>      langchain

The `pythonRemoveDeps` above can also be dropped.

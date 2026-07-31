From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Fri, 31 Jul 2026 08:02:54 +0000
Message-ID: <528328.rc3688967340@nixpkgs.nixlore.dev>
In-Reply-To: <528328.rc3650978721@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev> <528328.rc3650978721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#discussion_r3688967340
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -48,7 +45,7 @@ in
>  
>  buildPythonPackage {
>    pname = "steamworkspy";

There already is a package `steamworks` (unrelated to Valve) in nixpkgs. This one is just the Python API over the Valve's steamworks.

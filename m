From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.melange:_6.0.1_=E2=86=92_7.0.0?=
Date: Wed, 24 Jun 2026 13:50:19 +0000
Message-ID: <534809.rc3467590034@nixpkgs.nixlore.dev>
In-Reply-To: <534809.rc3467502692@nixpkgs.nixlore.dev>
References: <534809@nixpkgs.nixlore.dev> <534809.rc3467502692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534809#discussion_r3467590034
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
> @@ -21,15 +21,20 @@
> [...]
>    versionHash =
> -    if lib.versionAtLeast ocaml.version "5.4" then
> +    if lib.versionAtLeast ocaml.version "5.5" then
>        {
> -        version = "6.0.1-54";
> -        hash = "sha256-bV5TD8qlLt7wQdm9W0TyhDDBFFo/PdJXGgiscnsBFmc=";
> +        version = "7.0.0-55";
> +        hash = "sha256:f71d2910599c230506efe01f43e02d16d4468fdaea34b537e9e3dfd7383cdf56";

I copied the hashes that are displayed on the github web pages, e.g., https://github.com/melange-re/melange/releases/tag/7.0.0-55

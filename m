From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.graphite-web:_1.1.10-unstable-2?= =?utf-8?q?025-02-24_->_1.1.10-un=E2=80=A6?=
Date: Tue, 13 Oct 2026 19:20:36 +0000
Message-ID: <572826.rc4263005162@nixpkgs.nixlore.dev>
In-Reply-To: <572826.patch.2f201d33328a@nixpkgs.nixlore.dev>
References: <572826@nixpkgs.nixlore.dev> <572826.patch.2f201d33328a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572826#discussion_r4263005162
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphite-web/default.nix b/pkgs/development/python-modules/graphite-web/default.nix
> @@ -31,16 +32,20 @@
>  
>  buildPythonPackage {
>    pname = "graphite-web";
> -  version = "1.1.10-unstable-2025-02-24";
> +  version = "1.1.10-unstable-2026-07-19";
>    pyproject = true;

```suggestion
  pyproject = true;
  __structuredAttrs = true;
```

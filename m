From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape-extensions.inkstitch: 3.2.2 -> 3.3.0; python3Packages.pystitch: init at 1.0.1; python3Packages.pyembroidery: remove
Date: Sat, 29 Aug 2026 20:38:13 +0000
Message-ID: <547750.rc3887623710@nixpkgs.nixlore.dev>
In-Reply-To: <547750.patch.0bc160f2606b@nixpkgs.nixlore.dev>
References: <547750@nixpkgs.nixlore.dev> <547750.patch.0bc160f2606b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547750#discussion_r3887623710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystitch/default.nix b/pkgs/development/python-modules/pystitch/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "inkstitch";
> +    repo = "pystitch";
> +    rev = "8fc0b113e02ea81d9a507bfad3f7fd624a8895bd";

```suggestion
    tag = "v${finalAttrs.version}";
```

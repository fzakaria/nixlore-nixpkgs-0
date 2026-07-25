From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Sat, 25 Jul 2026 20:34:15 +0000
Message-ID: <528328.rc3650978721@nixpkgs.nixlore.dev>
In-Reply-To: <528328.patch.90138ba149a6@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev> <528328.patch.90138ba149a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#discussion_r3650978721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/steamworkspy/default.nix b/pkgs/development/python-modules/steamworkspy/default.nix
> @@ -48,7 +45,7 @@ in
>  
>  buildPythonPackage {
>    pname = "steamworkspy";

```suggestion
  pname = "steamworks";
```
and fix the attribute name. See https://github.com/philippj/SteamworksPy/blob/c021d1c186084d22a21817fc4fe5fad1e1c20a7e/setup.py#L17.

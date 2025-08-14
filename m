From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protontricks: 1.12.1 -> 1.13.0
Date: Thu, 14 Aug 2025 23:46:52 +0000
Message-ID: <433814.rc2277958160@nixpkgs.nixlore.dev>
In-Reply-To: <433814.patch.dd23ddf827f7@nixpkgs.nixlore.dev>
References: <433814@nixpkgs.nixlore.dev> <433814.patch.dd23ddf827f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433814#discussion_r2277958160
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
> @@ -49,7 +48,6 @@ buildPythonApplication rec {
>    nativeBuildInputs = [ setuptools-scm ];
>  
>    propagatedBuildInputs = [

```suggestion
  build-system = [ setuptools-scm ];

  dependencies = [
```

newish lingo that matches python more closely.

From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blanket: 0.7.0 -> 0.8.0
Date: Mon, 28 Jul 2025 07:08:16 +0000
Message-ID: <429004.rc2234995286@nixpkgs.nixlore.dev>
In-Reply-To: <429004.patch.b3e47fdddbd2@nixpkgs.nixlore.dev>
References: <429004@nixpkgs.nixlore.dev> <429004.patch.b3e47fdddbd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429004#discussion_r2234995286
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blanket/package.nix b/pkgs/by-name/bl/blanket/package.nix
> @@ -51,12 +51,6 @@ python3Packages.buildPythonApplication rec {
>  
>    format = "other";

```suggestion
  pyproject = false;
```

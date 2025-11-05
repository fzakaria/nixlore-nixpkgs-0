From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deye-dummycloud: init at c36009e
Date: Wed, 05 Nov 2025 14:07:45 +0000
Message-ID: <458603.rc2494670636@nixpkgs.nixlore.dev>
In-Reply-To: <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
References: <458603@nixpkgs.nixlore.dev> <458603.patch.8cf0821001c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458603#discussion_r2494670636
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deye-dummycloud/package.nix b/pkgs/by-name/de/deye-dummycloud/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nodejs,
> +}:
> +
> +buildNpmPackage {
> +  pname = "deye-dummycloud";
> +  version = "unstable-2025-05-20";

```suggestion
  version = "0-unstable-2025-05-20";
```

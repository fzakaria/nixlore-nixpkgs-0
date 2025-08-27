From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visidata: migrate to by-name
Date: Wed, 27 Aug 2025 17:35:03 +0000
Message-ID: <437592.rc2304817676@nixpkgs.nixlore.dev>
In-Reply-To: <437592.patch.34b9180a4d43@nixpkgs.nixlore.dev>
References: <437592@nixpkgs.nixlore.dev> <437592.patch.34b9180a4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437592#discussion_r2304817676
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4383,7 +4383,6 @@ with pkgs;
>  
>    vimwiki-markdown = python3Packages.callPackage ../tools/misc/vimwiki-markdown { };

```suggestion
```
For nixfmt CI

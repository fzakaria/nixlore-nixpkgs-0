From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unofficial-homestuck-collection: 2.7.2 -> 2.8.0
Date: Fri, 27 Mar 2026 20:52:18 +0000
Message-ID: <497215.rc3003178418@nixpkgs.nixlore.dev>
In-Reply-To: <497215.patch.5f903a934d33@nixpkgs.nixlore.dev>
References: <497215@nixpkgs.nixlore.dev> <497215.patch.5f903a934d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497215#discussion_r3003178418
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -15,13 +14,13 @@
> [...]
>    pname = "unofficial-homestuck-collection";
> -  version = "2.7.2";
> +  version = "2.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "GiovanH";
>      repo = "unofficial-homestuck-collection";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

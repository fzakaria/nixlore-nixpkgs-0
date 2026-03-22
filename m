From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefitool: a72 -> a73
Date: Sun, 22 Mar 2026 23:02:34 +0000
Message-ID: <497856.rc2972234896@nixpkgs.nixlore.dev>
In-Reply-To: <497856.patch.5fd29c8051f5@nixpkgs.nixlore.dev>
References: <497856@nixpkgs.nixlore.dev> <497856.patch.5fd29c8051f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497856#discussion_r2972234896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
> @@ -2,28 +2,29 @@
> [...]
> +  version = "A73";
>  
>    src = fetchFromGitHub {
> -    hash = "sha256-sVosxqUUvkZwJIY9FZ9N6xoDyBpSgTLFUmD4B9ymTHs=";
> +    hash = "sha256-XZGddj0i/r1rqntEcqU2AK6ihvqwN031TR12qmEmKLk=";
>      owner = "LongSoft";
>      repo = "uefitool";
>      tag = finalAttrs.version;

```suggestion
    owner = "LongSoft";
    repo = "uefitool";
    tag = finalAttrs.version;
    hash = "sha256-XZGddj0i/r1rqntEcqU2AK6ihvqwN031TR12qmEmKLk=";
```

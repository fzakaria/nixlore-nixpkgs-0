From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mark: 14.1.1 -> 15.0.0
Date: Wed, 15 Oct 2025 14:54:27 +0000
Message-ID: <449901.rc2432895804@nixpkgs.nixlore.dev>
In-Reply-To: <449901.patch.858b9901ff6d@nixpkgs.nixlore.dev>
References: <449901@nixpkgs.nixlore.dev> <449901.patch.858b9901ff6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449901#discussion_r2432895804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mark/package.nix b/pkgs/by-name/ma/mark/package.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "15.0.0";
>  
>    src = fetchFromGitHub {
>      owner = "kovetskiy";
>      repo = "mark";
> -    rev = "${version}";
> -    sha256 = "sha256-jKc5QugqfdjSQjK7SbLG02a9+YdFcweS+91LhdR0Dzg=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scryer: init at 0.17.0
Date: Sat, 25 Jul 2026 15:43:07 +0000
Message-ID: <534564.rc3650443972@nixpkgs.nixlore.dev>
In-Reply-To: <534564@nixpkgs.nixlore.dev>
References: <534564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534564#discussion_r3650443972
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scryer/package.nix b/pkgs/by-name/sc/scryer/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +let
> +  pname = "scryer";
> +  version = "0.17.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "scryer-media";
> +    repo = pname;
> +    rev = "${pname}-v${version}";

```suggestion
    repo = "scryer";
    rev = "scryer-v${version}";
```
This is an anit pattern we no longer do

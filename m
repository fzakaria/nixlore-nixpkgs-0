From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Sat, 23 Aug 2025 23:17:05 +0000
Message-ID: <436160.rc2296371086@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2296371086
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +    pname = "nmgui";
> +    version = "1.0.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "s-adi-dev";
> +      repo = "nmgui";
> +      tag = "v1.0.0";
> +      sha256 = "sha256-HS/n40Ng8S5N14DtEH/upwlxdzwCoOEJA40EMdCcLw4=io";

```suggestion
      hash = "sha256-HS/n40Ng8S5N14DtEH/upwlxdzwCoOEJA40EMdCcLw4=io";
```

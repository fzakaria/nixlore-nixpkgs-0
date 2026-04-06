From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] me3: init at 0.11.0
Date: Mon, 06 Apr 2026 16:30:30 +0000
Message-ID: <498117.rc3040463969@nixpkgs.nixlore.dev>
In-Reply-To: <498117.patch.a5019cfe3318@nixpkgs.nixlore.dev>
References: <498117@nixpkgs.nixlore.dev> <498117.patch.a5019cfe3318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498117#discussion_r3040463969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/me3/package.nix b/pkgs/by-name/me/me3/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    (steam.override {
> +      privateTmp = false;
> +    }).run-free;
> +
> +  src = fetchFromGitHub {
> +    owner = "garyttierney";
> +    repo = "me3";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```

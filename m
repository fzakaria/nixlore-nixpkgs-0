From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lizzieyzy: init at 2.5.3
Date: Thu, 09 Jul 2026 13:08:27 +0000
Message-ID: <537115.rc3551812182@nixpkgs.nixlore.dev>
In-Reply-To: <537115.patch.4e45d0e051e7@nixpkgs.nixlore.dev>
References: <537115@nixpkgs.nixlore.dev> <537115.patch.4e45d0e051e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537115#discussion_r3551812182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lizzieyzy/package.nix b/pkgs/by-name/li/lizzieyzy/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "yzyray";
> +    repo = "lizzieyzy";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-CVRJww1wNO9Ofpq7tu1SpcNL0c4WryhbMeLr2vH6IjQ=";
> +  };
> +
> +  mvnHash = "sha256-Lc6JO0c8QCQVjWxNFydyi16JHVnq35B1XGuJ+Qlb3Ck=";

```suggestion
  mvnHash = "sha256-07i0HLG00utWEpOF6F1g3pK0yN0QSzZo5ZNBbQgfuPY=";
```

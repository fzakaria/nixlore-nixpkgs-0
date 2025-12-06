From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] utf8proc: allow static build
Date: Sat, 06 Dec 2025 15:20:32 +0000
Message-ID: <465667.rc2595006767@nixpkgs.nixlore.dev>
In-Reply-To: <465667.patch.9e51fc9f9211@nixpkgs.nixlore.dev>
References: <465667@nixpkgs.nixlore.dev> <465667.patch.9e51fc9f9211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465667#discussion_r2595006767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/utf8proc/package.nix b/pkgs/by-name/ut/utf8proc/package.nix
> @@ -7,24 +7,26 @@
>    tmux,
>    fcft,
>    arrow-cpp,
> +  # build config

```suggestion
```

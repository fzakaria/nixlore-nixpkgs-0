From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: install man pages
Date: Tue, 02 Sep 2025 14:35:03 +0000
Message-ID: <439572.rc2316290176@nixpkgs.nixlore.dev>
In-Reply-To: <439572.patch.22ca9a2140c7@nixpkgs.nixlore.dev>
References: <439572@nixpkgs.nixlore.dev> <439572.patch.22ca9a2140c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439572#discussion_r2316290176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
> @@ -14,6 +14,7 @@
>    systemd,
>    xkeyboardconfig,
>    nixosTests,
> +  docutils ? null,

```suggestion
  docutils,
```
that will never be null

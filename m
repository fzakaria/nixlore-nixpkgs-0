From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 29 Sep 2026 23:50:27 +0000
Message-ID: <557438.rc4139470306@nixpkgs.nixlore.dev>
In-Reply-To: <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev> <557438.patch.ea9dc6dec0c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#discussion_r4139470306
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upbrr/package.nix b/pkgs/by-name/up/upbrr/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    # This patch corresponds to the upstream PR
> +    # https://github.com/autobrr/upbrr/pull/431 which fixs this.
> +    (fetchpatch {
> +      url = "https://github.com/autobrr/upbrr/commit/2b1faf8e1dfd006ffb97f3d694e2a6af71afad77.patch";
> +      hash = "sha256-/l2gb2zSLPJiFP7ffdGehc63EJrNLCGQvGCBYVPbRTI=";
> +    })
> +  ];
> +

```suggestion
```
All of this can be deleted by using `subPackages` below, because the offending test doesn't run.

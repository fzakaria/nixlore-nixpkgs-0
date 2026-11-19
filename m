From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] never-idle: init at 0.2.4
Date: Thu, 19 Nov 2026 14:00:19 +0000
Message-ID: <575205.rc4629764536@nixpkgs.nixlore.dev>
In-Reply-To: <575205.patch.2227066f1745@nixpkgs.nixlore.dev>
References: <575205@nixpkgs.nixlore.dev> <575205.patch.2227066f1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575205#discussion_r4629764536
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/never-idle/package.nix b/pkgs/by-name/ne/never-idle/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.2.4";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "layou233";
> +    repo = "NeverIdle";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```

From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 03:42:07 +0000
Message-ID: <472730.rc2637523382@nixpkgs.nixlore.dev>
In-Reply-To: <472730.patch.b4f1ca41c4d7@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev> <472730.patch.b4f1ca41c4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#discussion_r2637523382
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/ffvship/ffvship.nix b/pkgs/tools/video/ffvship/ffvship.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pkg-config,
> +  ffms,
> +  ffmpeg-headless,
> +  vship,
> +  nvidia ? false,
> +}:
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "FFVship";

```suggestion
  pname = "ffvship";
```

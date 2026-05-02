From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clock-rs: 0.1.216 -> 0.2.0
Date: Sat, 02 May 2026 15:15:33 +0000
Message-ID: <515890.rc3176815346@nixpkgs.nixlore.dev>
In-Reply-To: <515890.patch.0be42b759c89@nixpkgs.nixlore.dev>
References: <515890@nixpkgs.nixlore.dev> <515890.patch.0be42b759c89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515890#discussion_r3176815346
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clock-rs/package.nix b/pkgs/by-name/cl/clock-rs/package.nix
> @@ -6,16 +6,16 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Oughie";
>      repo = "clock-rs";
> -    tag = "v${finalAttrs.version}";
> -    sha256 = "sha256-sSofMZThR025O2J4PnOMWVEuBt/+oZ01yDAQAijca0A=";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-mC7jZ0ZCSfjpF+p2TtNjt7oRowYkOujSkbuFzChYJ3U=";

```suggestion
    hash = "sha256-mC7jZ0ZCSfjpF+p2TtNjt7oRowYkOujSkbuFzChYJ3U=";
```

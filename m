From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bouncy-ball-3d: init at 1.0
Date: Fri, 25 Sep 2026 18:48:31 +0000
Message-ID: <566806.rc4107640269@nixpkgs.nixlore.dev>
In-Reply-To: <566806.patch.e1d3287186b2@nixpkgs.nixlore.dev>
References: <566806@nixpkgs.nixlore.dev> <566806.patch.e1d3287186b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566806#discussion_r4107640269
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bouncy-ball-3d/package.nix b/pkgs/by-name/bo/bouncy-ball-3d/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "bouncy-ball-3d";
> +  version = "1.0";
> +
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "hein";
> +    repo = "bouncy-ball-3d";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

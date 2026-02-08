From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emoji-runner: init at 3.0.5
Date: Sun, 08 Feb 2026 03:38:04 +0000
Message-ID: <479812.rc2778449975@nixpkgs.nixlore.dev>
In-Reply-To: <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
References: <479812@nixpkgs.nixlore.dev> <479812.patch.f6aa2a624175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479812#discussion_r2778449975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emoji-runner/package.nix b/pkgs/by-name/em/emoji-runner/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "3.0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "alex1701c";
> +    repo = "EmojiRunner";
> +    tag = finalAttrs.version;
> +    hash = "sha256-Rt7Z0uEbzqRKxV1EpDr//RYaVr3D+Nj+7JS3EAO+hsM=";
> +    fetchSubmodules = true;

```suggestion
```
the repo has no submodules

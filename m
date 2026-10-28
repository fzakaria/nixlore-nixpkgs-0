From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exercise-timer: update upstream
Date: Wed, 28 Oct 2026 20:22:17 +0000
Message-ID: <580170.rc4405668692@nixpkgs.nixlore.dev>
In-Reply-To: <580170.rc4405497020@nixpkgs.nixlore.dev>
References: <580170@nixpkgs.nixlore.dev> <580170.rc4405497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580170#discussion_r4405668692
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
> @@ -22,11 +22,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  src = fetchFromGitLab {
> +    domain = "gitlab.gnome.org";
> +    owner = "World";
>      repo = "exercise-timer";
>      tag = "v${finalAttrs.version}";
>      hash = "sha256-81bGX5Oa5z5AbtYDzPcSyFsz0/zWcDw/Ky9n+EfnZNo=";
> +    forceFetchGit = true;
>      fetchLFS = true;

You're right, thanks for being sharp!

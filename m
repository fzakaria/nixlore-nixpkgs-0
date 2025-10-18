From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: Remove maxbrunet as maintainer
Date: Sat, 18 Oct 2025 15:28:51 +0000
Message-ID: <453234.rc2442466282@nixpkgs.nixlore.dev>
In-Reply-To: <453234.rc2442465333@nixpkgs.nixlore.dev>
References: <453234@nixpkgs.nixlore.dev> <453234.rc2442465333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453234#discussion_r2442466282
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
> @@ -41,7 +41,6 @@ let
>      homepage = "https://devpod.sh";
>      license = lib.licenses.mpl20;
>      maintainers = with lib.maintainers; [

Since there is only one maintainer left, I suggest this one liner to avoid lint errors.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gradio: 6.9.0 -> 6.19.0
Date: Fri, 03 Jul 2026 16:08:27 +0000
Message-ID: <525155.rc3520939014@nixpkgs.nixlore.dev>
In-Reply-To: <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
References: <525155@nixpkgs.nixlore.dev> <525155.patch.3aad7978d0a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525155#discussion_r3520939014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -104,7 +109,11 @@ buildPythonPackage (finalAttrs: {
>        ;
>      inherit pnpm;
>      fetcherVersion = 3;

Maybe we can also bump that to 4

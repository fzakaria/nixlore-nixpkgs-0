From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ueransim: 3.2.6 -> 3.2.8
Date: Mon, 20 Apr 2026 19:12:33 +0000
Message-ID: <511834.rc3113062380@nixpkgs.nixlore.dev>
In-Reply-To: <511834.patch.6aae5e74f829@nixpkgs.nixlore.dev>
References: <511834@nixpkgs.nixlore.dev> <511834.patch.6aae5e74f829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511834#discussion_r3113062380
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ue/ueransim/package.nix b/pkgs/by-name/ue/ueransim/package.nix
> @@ -63,8 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = unstableGitUpdater { };

```suggestion
  passthru.updateScript = nix-update-script { };
```

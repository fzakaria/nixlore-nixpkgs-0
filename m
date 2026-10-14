From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.updater: refactor `Ide` & `VersionInfo` methods
Date: Wed, 14 Oct 2026 19:55:16 +0000
Message-ID: <573006.rc4275566931@nixpkgs.nixlore.dev>
In-Reply-To: <573006.patch.5680b73ffc2c@nixpkgs.nixlore.dev>
References: <573006@nixpkgs.nixlore.dev> <573006.patch.5680b73ffc2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573006#discussion_r4275566931
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py b/pkgs/applications/editors/jetbrains/updater/jetbrains_nix_updater/ides.py
> @@ -13,45 +14,51 @@ class UpdateInfo(TypedDict):
>      urls: dict[str, str]
>  
>  
> -@dataclasses.dataclass(slots=True)
> +@dataclasses.dataclass

any reason you removed `slots`? Doesn't really matter though for this script.

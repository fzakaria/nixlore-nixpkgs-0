From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs31: fix CVE-2024-53920
Date: Tue, 15 Sep 2026 14:33:55 +0000
Message-ID: <563590.rc4016768414@nixpkgs.nixlore.dev>
In-Reply-To: <563590.rc4016640180@nixpkgs.nixlore.dev>
References: <563590@nixpkgs.nixlore.dev> <563590.rc4016640180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563590#discussion_r4016768414
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -111,6 +111,7 @@ in
>      variant = "mainline";
>      rev = "emacs-31.1";
>      hash = "sha256-lFT5Vt49G17t/fRm5yppO5p9ui10I9JNJVaGO1GPZFI=";
> +    patches = _: [ ./CVE-2024-53920.patch ];

done.

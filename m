From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: update to emacs-mac-30.2.1 for macOS 26 stability
Date: Fri, 19 Jun 2026 23:43:27 +0000
Message-ID: <533393.rc3444948068@nixpkgs.nixlore.dev>
In-Reply-To: <533393.rc3444422881@nixpkgs.nixlore.dev>
References: <533393@nixpkgs.nixlore.dev> <533393.rc3444422881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533393#discussion_r3444948068
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -146,14 +146,9 @@ in
>      pname = "emacs-mac";
>      version = "30.2.50";

> Makes sense. I have no idea what suffix to use though. We could do `30.2.50-<short hash>` or something like that

Usually we do something like `version = "30.2.50-unstable-<date of upstream commit>";`

Another possibility is to generate a patch restricted to the most important fixes and use it.

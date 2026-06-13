From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gscreenshot: migrate to pyproject; use hash; doCheck
Date: Sat, 13 Jun 2026 22:28:40 +0000
Message-ID: <530658.rc3408695801@nixpkgs.nixlore.dev>
In-Reply-To: <530658.patch.13db573f359b@nixpkgs.nixlore.dev>
References: <530658@nixpkgs.nixlore.dev> <530658.patch.13db573f359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530658#discussion_r3408695801
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gs/gscreenshot/package.nix b/pkgs/by-name/gs/gscreenshot/package.nix

why is `setuptools` part of the dependencies? Is that really needed?

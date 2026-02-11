From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Wed, 11 Feb 2026 20:36:17 +0000
Message-ID: <486114.rc2795401451@nixpkgs.nixlore.dev>
In-Reply-To: <486114.rc2789350702@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.rc2789350702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2795401451
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polaris-web/package.nix b/pkgs/by-name/po/polaris-web/package.nix

Oh, I think you meant the rebuilds by "not work" rather than the package failing to build. In that case it's definitely because of `finalAttrs.src.rev`, as it became "refs/tags/RELEASE.2025-10-15T17-29-55Z".

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdocker: enable strictDeps, enable structuredAttrs
Date: Fri, 21 Aug 2026 10:22:57 +0000
Message-ID: <552766.rc3829437768@nixpkgs.nixlore.dev>
In-Reply-To: <552766.rc3816226923@nixpkgs.nixlore.dev>
References: <552766@nixpkgs.nixlore.dev> <552766.rc3816226923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552766#discussion_r3829437768
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdocker/default.nix b/pkgs/build-support/fetchdocker/default.nix

Wouldn't expect so, the builder writes them to a file which is then consumed by Docker.

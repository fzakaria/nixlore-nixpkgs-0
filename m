From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Mon, 27 Oct 2025 19:47:53 +0000
Message-ID: <456138.c3453038043@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3453038043
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Dropping `stdenv/native` along the way, which was broken right now anyway - and causes infinite recursions through these `nativeTools` & co. arguments.

The changes here wouldn’t cause that without the `__splicedPackages` in `all-packages.nix`, right? Honestly, I somewhat prefer keeping this around for now as “canaries in the coalmine” to show us what issues that would cause  – although I do think it ought to be dropped in general.

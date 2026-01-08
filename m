From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swww: rename to awww, 0.11.2 -> 0.12.0
Date: Thu, 08 Jan 2026 03:07:28 +0000
Message-ID: <459649.c3721690233@nixpkgs.nixlore.dev>
In-Reply-To: <459649@nixpkgs.nixlore.dev>
References: <459649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459649#issuecomment-3721690233
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm aware that the binary names have been changed upstream.

This PR is on hold until a tag to be pushed. If we merged this as is, we would end up with the `awww` package which would provide the `swww` binary (ence why `mainProgram` still points to `swww`) which would be a pretty bad UX.

We could bump to an unstable commit, but I think it's best to just wait.

As for the upstream `flake.nix`, it wasn't was added by the main dev, so we shouldn't bother them about maintainer-ship of a system they do not use.

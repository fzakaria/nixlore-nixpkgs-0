From: "Vuks69" <Vuks69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kiro: init at 0.2.13
Date: Fri, 18 Jul 2025 19:19:48 +0000
Message-ID: <425607.c3090486462@nixpkgs.nixlore.dev>
In-Reply-To: <425607@nixpkgs.nixlore.dev>
References: <425607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425607#issuecomment-3090486462
X-GitHub-Login: Vuks69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I can find download links for anything else than x86_64-linux that are on version 0.1.0, I'm giving up on including anything other than that for now. (or just all 4 links that point to the same version)
While I can find the update links for linux, they seem to still be marked as 0.1.0 (despite latest as of now is 0.1.15), the links would point to a version that I'm unable to determine the version of, and whether they're the full tarball or some sort of diff/incremental tarball. `pkgdiff` is unhelpful because the structures of direct and update downloads are different.
I'm entirely unable to figure out the update links for darwin as mentioned earlier. At this point I'd rather just have a working MVP out there and wait until Kiro devs give packagers a way to properly determine the download sources.

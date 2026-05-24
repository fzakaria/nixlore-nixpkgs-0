From: "ItsShamed" <ItsShamed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unofficial-homestuck-collection: upgrade Electron requirement to 14
Date: Sun, 24 May 2026 21:02:38 +0000
Message-ID: <523535.c4529952906@nixpkgs.nixlore.dev>
In-Reply-To: <523535@nixpkgs.nixlore.dev>
References: <523535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523535#issuecomment-4529952906
X-GitHub-Login: ItsShamed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does the patch file modify the yarn.lock file, while also adding in a custom yarn.lock file as well. Pick one.

I can drop the lock file in the patch. The patched lock file does not seem referenceable in Nix code anyway.

> It also seems like the .patch file is missing an e on the end of its name.

`git-format-patch` shenanigans. Will fix when I get access to a computer.

> Also could we bump electron even newer? Nixpkgs unstable and 25.11 both use electron 41, so maybe we could just update to that? Not required though, just a thought.

I wouldn't risk it imo. Bumping from 9 to 41 seems like a big leap, and would surely introduce lots of breaking changes that need codebase refactoring. I want this patch to be a "quickfix".

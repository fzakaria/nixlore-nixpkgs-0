From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Wed, 06 May 2026 00:19:05 +0000
Message-ID: <514964.c4384168343@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4384168343
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It won't be too much to have 2 patches?

Imho if just a few patches (picked from upstream) can solve all of the regressions, then I don't think that's so bad.

For reference, Arch Linux currently applies two commits: file/file@f37cc42c535a08598d3ec4b4fa7aa73af7a8e223 and file/file@c54605718190ad8fe9c25cb475f1f32ca7cd54f7. The latter is the one that was mentioned in the python-magic issue.

(See: <https://gitlab.archlinux.org/archlinux/packaging/packages/file/-/tree/b97ddc35c257e98c2ff2a8f97b09f5b8875166ca>)

From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-desktop: video no longer plays
Date: Fri, 15 May 2026 04:46:10 +0000
Message-ID: <519073.c4456974092@nixpkgs.nixlore.dev>
In-Reply-To: <519073@nixpkgs.nixlore.dev>
References: <519073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519073#issuecomment-4456974092
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix would be to just update to v3 no?

When this issue was created I had a quick look into that.
- the new repo does not have any versions/tags/releases yep, builds are a based on the `main` branch
- new dependencies like CEF are now required (which was partially dropped in `nixpkgs` recently)
- there seem to be still a lot of changes in the Makefiles, which will make maintaining patches somewhat more taxing

nontheless: PRs are welcome

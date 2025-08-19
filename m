From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bup: 0.33.7 -> 0.33.8
Date: Tue, 19 Aug 2025 18:53:42 +0000
Message-ID: <434979.c3201867295@nixpkgs.nixlore.dev>
In-Reply-To: <434979@nixpkgs.nixlore.dev>
References: <434979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434979#issuecomment-3201867295
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The usual python packages are broken, everything else is good.

### `x86_64-linux`

  :x: 8 packages failed to build:

- datalad-gooey (python313Packages.datalad-gooey)
- datalad-gooey.dist (python313Packages.datalad-gooey.dist)
- python312Packages.datalad-gooey
- python312Packages.datalad-gooey.dist
- python312Packages.datalad-next
- python312Packages.datalad-next.dist
- python313Packages.datalad-next
- python313Packages.datalad-next.dist

  :white_check_mark: 15 packages built:

- bup
- datalad (python313Packages.datalad)
- datalad.dist (python313Packages.datalad.dist)
- git-annex
- git-annex-metadata-gui
- git-annex-metadata-gui.dist
- git-annex.doc
- python312Packages.datalad
- python312Packages.datalad.dist
- python312Packages.git-annex-adapter
- python312Packages.git-annex-adapter.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python313Packages.git-annex-adapter
- python313Packages.git-annex-adapter.dist

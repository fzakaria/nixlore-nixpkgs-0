From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.sphinx
Date: Fri, 18 Jul 2025 07:04:35 +0000
Message-ID: <424657.c3087497444@nixpkgs.nixlore.dev>
In-Reply-To: <424657@nixpkgs.nixlore.dev>
References: <424657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424657#issuecomment-3087497444
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `test_ext_intersphinx_cache.py`, check if something is already using ports that test uses: 1337, 1701 (and maybe 9341 ?)
For second one, maybe add `pytestFlags = [ "-vv" ];` to get more logs.

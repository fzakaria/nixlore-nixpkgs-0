From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emacsPackages.org
Date: Sun, 26 Jul 2026 14:02:19 +0000
Message-ID: <545949.c5083803815@nixpkgs.nixlore.dev>
In-Reply-To: <545949@nixpkgs.nixlore.dev>
References: <545949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545949#issuecomment-5083803815
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we could introduce a script that strips the metadata in some deterministic way

This is a known issue of `elpaBuild`.  I am working on a new version of `elpaBuild` which uses source code as `src` instead of upstream-built tarballs.  So the new `elpaBuild` won't have this issue.  In addition, the new `elpaBuild` avoids some other issues such as upstream-built tarballs being deleted.

---

~~I do not think version.inc is changed.  I compare the "old" org-9.8.7.tar on my system and the newly downloaded org-9.8.7.tar.lz.~~

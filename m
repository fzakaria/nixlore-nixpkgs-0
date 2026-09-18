From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-doc: fix unpatched shebang, modernize
Date: Fri, 18 Sep 2026 19:46:14 +0000
Message-ID: <564567.r5251949826@nixpkgs.nixlore.dev>
In-Reply-To: <564567@nixpkgs.nixlore.dev>
References: <564567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564567#pullrequestreview-5251949826
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- After rebasing on the merge base between `master` and `staging` (2e032a04454b525daa6c6651264aaa5d3e98cf54 at the time of writing) on `x86_64-linux`:
  - Verified that `gtk-doc` builds
  - Verified that `$out/bin/gtkdocize --help` outputs help text
  - Verified that the build output diff is what you'd expect (store paths + the fixed shebang)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

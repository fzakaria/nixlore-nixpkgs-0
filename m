From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 17:46:39 +0000
Message-ID: <455186.c3444243804@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#issuecomment-3444243804
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this merged with these commit messages???

@dotlambda Do you mean that they start with `pkgs/`? I yes sorry, that was my mistake; I had not noticed the `pkgs/` prefix (and the Github Actions runner correctly extracted `ceph, ceph.passthru.tests, pkgs/ceph, pkgs/ceph.passthru.tests` for ofborg as usual, so it looked correct).

The rest of the commit messages looks correct to me (they describe what they do, and the commits are correctly split into the independent refactorings we desired to be extracted from #443671).

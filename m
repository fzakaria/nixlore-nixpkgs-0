From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Tue, 28 Apr 2026 22:44:01 +0000
Message-ID: <514531.c4339613953@nixpkgs.nixlore.dev>
In-Reply-To: <514531@nixpkgs.nixlore.dev>
References: <514531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514531#issuecomment-4339613953
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. This is an ECL bug (https://gitlab.com/embeddable-common-lisp/ecl/-/work_items/828) which is fixed on ECL's `develop` branch. We should probably import https://gitlab.com/embeddable-common-lisp/ecl/-/merge_requests/370/diffs?commit_id=61a14dfc6681f674ae5673856c0749fdf4af6564, but upstream is also planning on having a bugfix release. I don't have time to prepare a patch today, but I will do it tomorrow.

cc @NixOS/lisp

From: "w-lfchen" <w-lfchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_obsidian_(nixpkgs)_1.12.7:_internal_PDF_viewer_fails_to_loa?= =?utf-8?q?d_PDFs_(app://_CORS_errors)_=E2=80=94_upstream_AppImage_works?=
Date: Sat, 30 May 2026 13:10:26 +0000
Message-ID: <523846.c4582916492@nixpkgs.nixlore.dev>
In-Reply-To: <523846@nixpkgs.nixlore.dev>
References: <523846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523846#issuecomment-4582916492
X-GitHub-Login: w-lfchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, please follow the bug report templates we have such that maintainers are notified of bug reports. i was only made aware of this today through #525772, which aims to resolve this bug (i'll take a look in a second).

currently, we have the electron version pinned to 40 everywhere newer than 25.05 due to electron 39 (what upstream ships) being eol and at the time of pinning, the newer electron version shad a different bug. i'm praying that the next upstream release bumps electron, but i'm not sure when the next release is happening. i'll backport the fix to 26.05 (and also see whether i can backport the current obsidian version to 25.11)

in short: it's a mess, i'll see what i can do

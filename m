From: "lulu-berlin" <lulu-berlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_obsidian_(nixpkgs)_1.12.7:_internal_PDF_viewer_fails_to_loa?= =?utf-8?q?d_PDFs_(app://_CORS_errors)_=E2=80=94_upstream_AppImage_works?=
Date: Sun, 31 May 2026 22:38:20 +0000
Message-ID: <523846.c4588421319@nixpkgs.nixlore.dev>
In-Reply-To: <523846@nixpkgs.nixlore.dev>
References: <523846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523846#issuecomment-4588421319
X-GitHub-Login: lulu-berlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @w-lfchen and sorry for not following the bug report template. I'm glad to hear that this is a known issue and that it's being worked on.

PS: I was able to install the fix by adding another `nixpkgs` input to my nixos configuration flake that references `staging-next` branch which already has the fix and it works perfectly. Thanks very much! 😃

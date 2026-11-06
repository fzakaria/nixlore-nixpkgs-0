From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_remove_withVendoredCACert;_2.3.0-rolling-2?= =?utf-8?q?026-11-05_=E2=86=92_2.3.0-rolling-2026-11-06?=
Date: Fri, 06 Nov 2026 15:07:53 +0000
Message-ID: <583917.c6688048473@nixpkgs.nixlore.dev>
In-Reply-To: <583917@nixpkgs.nixlore.dev>
References: <583917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583917#issuecomment-6688048473
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The comment by Sandro was meant so that it would unconditionally use the Nixpkgs cacert bundle, not unconditionally use the vendored bundle. That allows us to change the bundle and it would propagate to this package.

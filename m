From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sun, 04 Oct 2026 21:16:51 +0000
Message-ID: <567960.c5984470972@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-5984470972
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* No blockers for PHP. We'll need to remove PHP 8.2, but this will happen before breaking-change restriction.
* test-driver: we have some Darwin-related stuff that is pending refview, but to my knowledge Darwin is mostly consumed via unstable, so not a blocker for this release.
* Postgresql: will need to remove the oldest minor again, but this will happen right before branch-off as documented in https://nixos.org/manual/nixos/stable/#module-services-postgres-versioning

From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 22 Oct 2025 23:18:53 +0000
Message-ID: <444721.c3434503493@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3434503493
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon and I are pushing PR #271762 as an initial effort for `buildPythonPackage (finalAttrs: { })` support provided by PR #271387.

#271762 proposes an interface change of specifying custom `stdenv` for Python packages, but also provides a fully transparent compatibility layer, making the PR backward-compatible implementation-wise but breaking documentation-wise.

1. Will it be restricted after we restrict all the breaking changes in the release schedule?
2. If so, could it be considered a release blocker? This is the last mile to land `buildPythonPackage`'s fixed-point arguments support.

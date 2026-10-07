From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_26.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Wed, 07 Oct 2026 11:03:31 +0000
Message-ID: <567960.c6036571818@nixpkgs.nixlore.dev>
In-Reply-To: <567960@nixpkgs.nixlore.dev>
References: <567960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567960#issuecomment-6036571818
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `lld_21` issue #571232 should be addressed before 26.11 releases.

- #571232

If the upstream doesn't backport the fix to `lld_21` in time, we could fetch the patch for `lld_21`.

Update: Issue #571232 is addressed by `staging` PR #568680, and the fix will land `master` with PR #571813

From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pyiceberg:_disable_timing-sensi?= =?utf-8?q?tive_test_and_pydantic=E2=80=A6?=
Date: Wed, 11 Mar 2026 02:32:25 +0000
Message-ID: <493534.c4035773852@nixpkgs.nixlore.dev>
In-Reply-To: <493534@nixpkgs.nixlore.dev>
References: <493534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493534#issuecomment-4035773852
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix - I see that the same timing issue is happening on 25.11 so I'm going to try to manually backport that part. (Looks like the deprecation warning is not applicable as 25.11 is on an older pydantic version.)

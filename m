From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: skip documentation tests
Date: Sat, 05 Sep 2026 09:23:14 +0000
Message-ID: <560020.r5120666356@nixpkgs.nixlore.dev>
In-Reply-To: <560020@nixpkgs.nixlore.dev>
References: <560020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560020#pullrequestreview-5120666356
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure if we really need to disable `tests/test_docs.py::test_map_code_blocks`, but upstream might add new formatter-dependent tests in that file, so I guess this is fine.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.inline-snapshot` build on `x86_64-linux`

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>

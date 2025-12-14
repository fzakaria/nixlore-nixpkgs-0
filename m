From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.sentencepiece: fix segfault on import for darwin
Date: Sun, 14 Dec 2025 04:36:30 +0000
Message-ID: <470582.c3650202939@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582#issuecomment-3650202939
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note for other reviewers: `set SPM_ENABLE_SHARED=OFF` disables building shared libraries. We may be able to revert this once the upstream error is fixed: https://github.com/google/sentencepiece/issues/1145 and https://github.com/google/sentencepiece/issues/1150

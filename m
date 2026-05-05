From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrustc: 0.11.2 -> 0.12.0
Date: Tue, 05 May 2026 23:28:55 +0000
Message-ID: <511058.c4383932089@nixpkgs.nixlore.dev>
In-Reply-To: <511058@nixpkgs.nixlore.dev>
References: <511058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511058#issuecomment-4383932089
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `x86_64-linux` build for this package has been broken since the `gcc15` bump in #471587; this PR fixes it.

ZHF: #516381

From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphest: 1.8.2-unstable-2026-01-21 -> 1.9.1
Date: Thu, 22 Oct 2026 21:16:31 +0000
Message-ID: <576208.c6351499127@nixpkgs.nixlore.dev>
In-Reply-To: <576208@nixpkgs.nixlore.dev>
References: <576208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576208#issuecomment-6351499127
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think it is some tests in the Rust subpackage. The failure is not reproducible because it depends on race conditions. I already disabled the tests that would most probably fail. The infrastructure of Hydra seems to be high performance enough to never trigger more test failure (according to past experience).

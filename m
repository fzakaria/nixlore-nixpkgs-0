From: "collinfunk" <collinfunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Sun, 08 Feb 2026 23:01:24 +0000
Message-ID: <487081.c3868512720@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3868512720
X-GitHub-Login: collinfunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do have tests for bounded memory usage, but they are all run with `ulimit -v` set very low. Typically it is set to a few MB more than an invocation of that program which does nothing. E.g., a few MB more than what is used by `fold /dev/null` when testing `fold`.

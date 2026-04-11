From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sat, 11 Apr 2026 14:58:56 +0000
Message-ID: <506671.c4229628803@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4229628803
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * The npm registry still works (as of now). @anthropic-ai/claude-code is at 2.1.101, and we've been updating without problems ([claude-code: 2.1.92 -> 2.1.97 #507800](https://github.com/NixOS/nixpkgs/pull/507800) landed 2.1.97 last week).

ah, I think at the time this PR was opened the latest version (at least in nixos-unstable) was 2.1.88, which was gone from npmjs (probably because it's the version that leaked the source code), so the `claude-code` package was broken, and I think I assumed after seeing this PR that this was because Anthropic had changed their distribution channel and the npm registry would not work going forward.

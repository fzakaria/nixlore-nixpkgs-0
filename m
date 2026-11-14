From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: install only the host OS's optional dependencies
Date: Sat, 14 Nov 2026 05:35:46 +0000
Message-ID: <587532.c6872482953@nixpkgs.nixlore.dev>
In-Reply-To: <587532@nixpkgs.nixlore.dev>
References: <587532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587532#issuecomment-6872482953
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closed, replaced by #587973.

The branch was force-pushed after the PR was closed and GitHub refuses to reopen a PR in that state (`state cannot be changed. The opencode-node-modules-os branch was force-pushed or recreated`), so the same commit is now open there, rebased onto current `master`. The content is identical to `5d946d835`, and it addresses the three review points from this thread (cross builds, `--os` quoting, the `installPhase` comment).

(Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was produced with pi 1.5.2, primary model `opencode-go/deepseek-v4.1-flash`.)

From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: veloren
Date: Mon, 17 Nov 2025 22:28:51 +0000
Message-ID: <461548.c3544116718@nixpkgs.nixlore.dev>
In-Reply-To: <461548@nixpkgs.nixlore.dev>
References: <461548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461548#issuecomment-3544116718
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I don't have time to work on this right now but if you start a PR I can help you reviewing it.

> Maybe https://github.com/veloren/veloren/commit/a57777f35c049932043cbfe5dc4b2c965697bf26 fixes this?

Probably, yes. The build generally breaks when the rust in Nixpkgs is updated (because veloren uses unstable features). If upstream is already using a recent enough nightly toolchain the fix is to simply backport some commits.

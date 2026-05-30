From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build flake: gnupatch
Date: Sat, 30 May 2026 01:38:49 +0000
Message-ID: <525260.c4581186860@nixpkgs.nixlore.dev>
In-Reply-To: <525260@nixpkgs.nixlore.dev>
References: <525260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525260#issuecomment-4581186860
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info. That test was known to be broken on zfs, but sounds like it's just plain flaky too (although I can't reproduce it using your one-liner). I've made a PR to disable it: #525807. Please feel free to take a look/test.

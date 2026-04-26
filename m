From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 142.0.10 -> 147.0.10
Date: Sun, 26 Apr 2026 19:49:21 +0000
Message-ID: <513755.c4322860209@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755#issuecomment-4322860209
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get that. From my experience in working on nixpkgs, the way we usually go about this is bump the dependency anyway and patch the dependents if needed and upstream doesn't catch up in time. Pinning is usually discouraged. In some cases we keep multiple versions of a dependency around, but not if they're EOL. But FWICT there are never two Chromium versions supported at the same time. I'd assume the same holds true for CEF.

Can you estimate when https://github.com/GraphiteEditor/Graphite/pull/4048 will land? If it's going to land soon, I'd suggest we wait a bit until it does, then bump CEF and graphite here, then check if anything breaks on the next CEF update.

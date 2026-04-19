From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{ghidra-bridge,jfx-bridge,pyhidra}: drop
Date: Sun, 19 Apr 2026 14:26:39 +0000
Message-ID: <507105.r4135998062@nixpkgs.nixlore.dev>
In-Reply-To: <507105@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105#pullrequestreview-4135998062
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Verified that syncing libb's `dependencies` as proposedt in this PR would at least get us past `pythonRuntimeDepsCheck` if we had pycparser 2.x, so that's definitely an improvement and shouldn't cause any issues.

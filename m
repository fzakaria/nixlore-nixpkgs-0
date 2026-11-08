From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: mark as insecure due to accepting eMudhra TLS certs
Date: Sun, 08 Nov 2026 03:28:49 +0000
Message-ID: <584791.c6716719585@nixpkgs.nixlore.dev>
In-Reply-To: <584791@nixpkgs.nixlore.dev>
References: <584791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584791#issuecomment-6716719585
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I saw a PR for blink-qt ([#577808](https://github.com/NixOS/nixpkgs/pull/577808)) which uses qtwebengine that changed the certs to come from ours

I don't think this is really related as the PR likely only concerns TLS connections from the software itself, not Qt WebEngine which probably uses libnss like Chromium

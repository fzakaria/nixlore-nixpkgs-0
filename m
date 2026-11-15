From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aioquic_1_2: move to proper package; mitmproxy: use aioquic_1_2 properly
Date: Sun, 15 Nov 2026 23:24:03 +0000
Message-ID: <588368.r5913461239@nixpkgs.nixlore.dev>
In-Reply-To: <588368@nixpkgs.nixlore.dev>
References: <588368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588368#pullrequestreview-5913461239
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Why did you remove `meta.broken`? Now `python3Packages.mitmproxy` has failing tests. Please restore 6236434262f5d164107ea9f5d6969679218da283.

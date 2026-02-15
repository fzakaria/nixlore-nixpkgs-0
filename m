From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: move environment variables into env for structuredAttrs
Date: Sun, 15 Feb 2026 10:00:25 +0000
Message-ID: <489960.c3904089028@nixpkgs.nixlore.dev>
In-Reply-To: <489960@nixpkgs.nixlore.dev>
References: <489960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489960#issuecomment-3904089028
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or - and I'd prefer this - we could set `__structuredAttrs = true;` for `arrow-cpp`, that also seems to fix it, and would also allow me to get ahead of the curve on updating `python3Packages.pyarrow` which references these env variables directly.

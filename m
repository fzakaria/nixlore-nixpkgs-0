From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity: 1.11.3-6583016683339776 -> 1.11.3
Date: Wed, 19 Nov 2025 13:39:25 +0000
Message-ID: <463071.c3552767376@nixpkgs.nixlore.dev>
In-Reply-To: <463071@nixpkgs.nixlore.dev>
References: <463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463071#issuecomment-3552767376
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deftdawg For me the browser just worked after I provided it a concrete path.

1. Install Chromium or Google Chrome as typical
2. Get it's runtime path `which chromium`: `/etc/profiles/per-user/user/bin/chromium`
3. Set it in Chrome Binary Path in Antigravity Browser settings

I'll try to figure out a fix for this auto-detection functionality but no promises.

To avoid spamming the PR with unrelated stuff, please make a feature request/bug report as appropriate. https://github.com/NixOS/nixpkgs/issues/new/choose

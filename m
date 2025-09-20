From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium,chromedriver: 140.0.7339.127 -> 140.0.7339.185
Date: Sat, 20 Sep 2025 22:01:42 +0000
Message-ID: <443869.c3315287196@nixpkgs.nixlore.dev>
In-Reply-To: <443869@nixpkgs.nixlore.dev>
References: <443869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443869#issuecomment-3315287196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's the upstream https://github.com/chromium/chromium/commit/ae6950f6fb2ee87e3a04b47f7da2dc0e8f078dcb change. Not the first program that breaks on dmabuf tranche formats on my card. I'll do a bit of experimenting with local reverts and file upstream bug.

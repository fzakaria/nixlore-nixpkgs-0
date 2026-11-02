From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uv-build: make patch unconditional
Date: Mon, 02 Nov 2026 18:06:40 +0000
Message-ID: <581119.c6584549967@nixpkgs.nixlore.dev>
In-Reply-To: <581119@nixpkgs.nixlore.dev>
References: <581119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581119#issuecomment-6584549967
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It could be conditional as is. The idea is to ensure that future updates do not silently break the patch as happened in the last update. I'll close this PR if the idea is not appealing to you.

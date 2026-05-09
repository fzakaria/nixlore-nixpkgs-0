From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.av: 16.1.0 -> 17.0.1
Date: Sat, 09 May 2026 08:21:43 +0000
Message-ID: <513194.c4412026271@nixpkgs.nixlore.dev>
In-Reply-To: <513194@nixpkgs.nixlore.dev>
References: <513194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513194#issuecomment-4412026271
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Worth noting that this update does not fix the current build failure on `aarch64-darwin` caused by #507470.

the issue is not with av, but ffmpeg-headless, rebuild locally it usually fixes the issue

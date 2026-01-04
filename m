From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.f3d: set fetchLFS to fix reproducibility
Date: Sun, 04 Jan 2026 04:18:41 +0000
Message-ID: <476540.c3707609097@nixpkgs.nixlore.dev>
In-Reply-To: <476540@nixpkgs.nixlore.dev>
References: <476540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476540#issuecomment-3707609097
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is OK - the source including LFS files is 100M, which is slightly annoying, but there's only a few releases per year and anyway this is not entirely atypical for these large C++ projects, and should also allow enabling tests at some point.

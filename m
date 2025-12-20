From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix cross compilation
Date: Sat, 20 Dec 2025 08:31:41 +0000
Message-ID: <472619.r3600877525@nixpkgs.nixlore.dev>
In-Reply-To: <472619@nixpkgs.nixlore.dev>
References: <472619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472619#pullrequestreview-3600877525
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This override pattern is used in other packages and advertised to work in the nixpkgs javascript documentation. While removing this override works now, it may cause issues in the future.

I'd much prefer for the root cause to be fixed, since splicing used to work before.

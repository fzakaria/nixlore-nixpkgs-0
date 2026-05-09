From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue: test improvements
Date: Sat, 09 May 2026 22:57:23 +0000
Message-ID: <517565.c4413899190@nixpkgs.nixlore.dev>
In-Reply-To: <517565@nixpkgs.nixlore.dev>
References: <517565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517565#issuecomment-4413899190
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `tests` file takes `pkgs` as an arg only since 03bb7d81954de1161110e4b8da50bd7e14f3b17e, so I'll have to overlay `cue` in directly

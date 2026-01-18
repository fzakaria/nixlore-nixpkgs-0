From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 0-unstable-2025-11-24 -> 0-unstable-2026-02-13
Date: Sun, 18 Jan 2026 11:15:07 +0000
Message-ID: <467601.c3765182063@nixpkgs.nixlore.dev>
In-Reply-To: <467601@nixpkgs.nixlore.dev>
References: <467601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467601#issuecomment-3765182063
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation, there are actually regressions in crosvm that I think are worth avoiding.  I suggest not updating until:

- rutabaga_gfx is updated past 0.1.76-chromeos
- https://crrev.com/c/7486920, https://crrev.com/c/7486921 and https://crrev.com/c/7484697 have landed

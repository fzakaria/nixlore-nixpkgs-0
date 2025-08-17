From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix 1.74 build for darwin: drop redundant patch
Date: Sun, 17 Aug 2025 08:15:47 +0000
Message-ID: <434404.c3194219009@nixpkgs.nixlore.dev>
In-Reply-To: <434404@nixpkgs.nixlore.dev>
References: <434404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434404#issuecomment-3194219009
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval failure on aarch64-darwin seems unrelated: https://github.com/NixOS/nixpkgs/actions/runs/17018647571/job/48244578248?pr=434404 (looks like a networking hiccup). Force pushing to restart CI...

**Update:** force-pushed, eval works now.

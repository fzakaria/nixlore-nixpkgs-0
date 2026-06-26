From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add lua option for Lua scripting support
Date: Fri, 26 Jun 2026 10:53:18 +0000
Message-ID: <535081.c4808857138@nixpkgs.nixlore.dev>
In-Reply-To: <535081@nixpkgs.nixlore.dev>
References: <535081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535081#issuecomment-4808857138
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Poked some nginx maintainers via proxy at saltsprint today, didn't get any negative feedback.

The blast radius seems small, it removes a bunch of error-prone lua path surgery in nixpkgs, has a VM test, and I plan to make more use of this in my infra, so I queued it in.

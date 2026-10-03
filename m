From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeDash: check using dash -n
Date: Sat, 03 Oct 2026 17:49:17 +0000
Message-ID: <569694.c5971827528@nixpkgs.nixlore.dev>
In-Reply-To: <569694@nixpkgs.nixlore.dev>
References: <569694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569694#issuecomment-5971827528
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh why is this a mass rebuild?

ah I guess because writeDash is used in the check of writePython..

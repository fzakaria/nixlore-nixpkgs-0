From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: catch up missed timer runs (Persistent=true)
Date: Mon, 31 Aug 2026 23:59:13 +0000
Message-ID: <558600.c5486483002@nixpkgs.nixlore.dev>
In-Reply-To: <558600@nixpkgs.nixlore.dev>
References: <558600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558600#issuecomment-5486483002
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, at some point (not this PR) we may also want to make `interval` configurable per `command` to avoid firing them all at once.

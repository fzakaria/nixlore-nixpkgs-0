From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: use finalAttrs.src in passthru.doc
Date: Tue, 17 Mar 2026 14:59:48 +0000
Message-ID: <500741.c4075639495@nixpkgs.nixlore.dev>
In-Reply-To: <500741@nixpkgs.nixlore.dev>
References: <500741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500741#issuecomment-4075639495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you depending on the python docs? They are barely maintained and very out of date. I'd rather consider yanking them entirely.

Oh, confused with `pkgs/development/interpreters/cpython/docs/` :facepalm:

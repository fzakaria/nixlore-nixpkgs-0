From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 23 Aug 2026 01:24:12 +0000
Message-ID: <550771.c5383569955@nixpkgs.nixlore.dev>
In-Reply-To: <550771@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#issuecomment-5383569955
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first, I thought the absolute path could be set both as `file:/path/to/db` and `file:///path/to/db` (URL style), but judging from the [docs for the underlying SQLite library](https://docs.turso.tech/sdk/ts/reference#local-development), it can only be the first one, which makes it a little easier to handle. 
Added an extra `ReadWritePath` and a note under `environment.DATABASE_URL`

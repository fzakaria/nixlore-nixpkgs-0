From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyarrow: disable test that breaks on Darwin
Date: Thu, 08 Jan 2026 20:11:41 +0000
Message-ID: <477944.c3725577799@nixpkgs.nixlore.dev>
In-Reply-To: <477944@nixpkgs.nixlore.dev>
References: <477944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477944#issuecomment-3725577799
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could also try adding the path to __impureHostDeps, but this is also fine.

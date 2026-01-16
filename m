From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.python-etcd
Date: Fri, 16 Jan 2026 16:04:34 +0000
Message-ID: <480064.c3760751440@nixpkgs.nixlore.dev>
In-Reply-To: <480064@nixpkgs.nixlore.dev>
References: <480064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480064#issuecomment-3760751440
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failure occurred after #469041 was merged which included https://github.com/urllib3/urllib3/pull/3622.

I've raised a PR to fix and also cleanup Patroni's expression.

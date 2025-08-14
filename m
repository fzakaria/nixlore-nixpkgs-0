From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05]: nixos/slurm: remove mysql/InnoDB tuning settings, unbreak test
Date: Thu, 14 Aug 2025 07:10:57 +0000
Message-ID: <432790.c3187224054@nixpkgs.nixlore.dev>
In-Reply-To: <432790@nixpkgs.nixlore.dev>
References: <432790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432790#issuecomment-3187224054
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther it seems that ofborg is still out of order:
```
 error: cannot open connection to remote store 'daemon': error: reading from file: Connection reset by peer
```

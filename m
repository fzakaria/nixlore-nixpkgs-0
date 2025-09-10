From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 10 Sep 2025 06:59:44 +0000
Message-ID: <437170.c3273581298@nixpkgs.nixlore.dev>
In-Reply-To: <437170@nixpkgs.nixlore.dev>
References: <437170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437170#issuecomment-3273581298
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We have recently introduced [`pgdumpAllOptions`](https://github.com/NixOS/nixpkgs/pull/438371) and [`pg_dumpall`](https://www.postgresql.org/docs/current/app-pg-dumpall.html) has this option:
> 
> > `--exclude-database=pattern`
> > Do not dump databases whose name matches pattern.
> 
> Does that solve it already?

This looks like a better way to do this, thus closing. Feel free to re-open, if you disagree, ofc.

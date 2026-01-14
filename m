From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Wed, 14 Jan 2026 17:27:41 +0000
Message-ID: <431640.c3750704120@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3750704120
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using a local repository (which I assume refers to a "path" repository in the context of this issue) does not necessarily mean it is on the "same" machine. You can set this to any filesystem path, including one that is mounted to external media, a NFS drive, or even a FUSE filesystem that is physically located on different devices/machines. In my use case, I simply want the ability to manually back up a self-hosted web application's database to an external SSD before I make major version upgrades and configuration changes.

In terms of "should the stanza be created on activation", I'd say these examples, even though they appear to be "local" have the same kinds of problems. If your external SSD needs to be available at all times to prevent failing deployments, that's no good either.

I don't see a good solution to this, yet.

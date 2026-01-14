From: "Technius" <Technius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pgbackrest: Default configuration issues
Date: Wed, 14 Jan 2026 06:29:51 +0000
Message-ID: <431640.c3748007149@nixpkgs.nixlore.dev>
In-Reply-To: <431640@nixpkgs.nixlore.dev>
References: <431640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431640#issuecomment-3748007149
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you deploy the PG machine before the backup machine, this should not fail on activation, just because the backup machine is not available, yet.

Fair enough.

> Why would a local (as in local-to-PG) pgBackRest repo be useful? What's the point of having backups, if they run on the same machine as your PG service?

Using a local repository (which I assume refers to a "path" repository in the context of this issue) does not necessarily mean it is on the "same" machine. You can set this to any filesystem path, including one that is mounted to external media, a NFS drive, or even a FUSE filesystem that is physically located on different devices/machines. In my use case, I simply want the ability to manually back up a self-hosted web application's database to an external SSD before I make major version upgrades and configuration changes.

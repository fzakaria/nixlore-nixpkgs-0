From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minio: drop, minio-client: mark with knownVulnerabilities
Date: Mon, 12 Oct 2026 20:48:13 +0000
Message-ID: <572974.c6132349865@nixpkgs.nixlore.dev>
In-Reply-To: <572974@nixpkgs.nixlore.dev>
References: <572974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572974#issuecomment-6132349865
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aciceri @kalbasit This PR drops the `ncps-storage-s3` test you're maintaining. It probably hasn't been running since April (#491337). I wanted to give you a short headsup and i think adding it again should be no problem but it needs to migrated to some other s3 backend as well as to use something other then the minio-client.
> 
> For the s3 backend an option could be either garage or a systemd service with something along the lines of `rclone serve s3 /data --addr :9000 --auth-key "easy-key,easy-secret"` (got the idea from [here](https://github.com/lxc/incus/issues/2956#issuecomment-3932964884)).
> 
> You could also take a look at the nextcloud test: [`master`/nixos/tests/nextcloud/with-objectstore.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nextcloud/with-objectstore.nix?rgh-link-date=2026-10-12T15%3A12%3A48Z). But having different setups is IMHO also quite interesting so that the tests represent a broader range of setups.

Sounds good then, I will follow-up with a fix to it myself. Thank you!

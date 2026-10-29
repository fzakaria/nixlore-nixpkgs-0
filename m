From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: Allow jukebox mode to work
Date: Thu, 29 Oct 2026 01:03:38 +0000
Message-ID: <579919.c6484961976@nixpkgs.nixlore.dev>
In-Reply-To: <579919@nixpkgs.nixlore.dev>
References: <579919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579919#issuecomment-6484961976
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it does something. Crashes here https://github.com/navidrome/navidrome/blob/ec2e0a9ea9cd7c2f08f930fc0579b991e1fe0900/cmd/user.go#L126-L130 with
> FATA[0000] Error getting password                        error="inappropriate ioctl for device"

https://gist.github.com/RossSmyth/7e7986fa83641b2965db2b42e214a51f

Also requires changing the `systemd-run` wrapper to `--pipe` from `--pty`

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etc: clear stale opaque markers from mutable overlay upperdir
Date: Mon, 08 Jun 2026 02:11:19 +0000
Message-ID: <507963.c4644903794@nixpkgs.nixlore.dev>
In-Reply-To: <507963@nixpkgs.nixlore.dev>
References: <507963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507963#issuecomment-4644903794
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this did not solve my issue. While updating my desktop today I: 

1. Deleted the symlink at `/etc/nixos/nixpkgs`
2. nixos -rebuild boot
3. reboot

`ls -al /etc/nixos`

no symlink was there.

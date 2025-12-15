From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] samba: 4.22.5 -> 4.22.6
Date: Mon, 15 Dec 2025 16:22:21 +0000
Message-ID: <468880.c3656514800@nixpkgs.nixlore.dev>
In-Reply-To: <468880@nixpkgs.nixlore.dev>
References: <468880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468880#issuecomment-3656514800
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add that this was reported in #467002 (and I can reproduce as well) that the current version of Samba Breaks Time Machine Backups (that is, the native Backup-Functionality of macOS / darwin to Samba servers. This backport for me thus has a very high priority, as I just wasted an entire weekend trying to figure out why my backup setup didn't work with 25.11.

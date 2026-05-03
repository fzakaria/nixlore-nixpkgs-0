From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: don't leak occ commands to journal
Date: Sun, 03 May 2026 02:21:41 +0000
Message-ID: <515392.c4365207909@nixpkgs.nixlore.dev>
In-Reply-To: <515392@nixpkgs.nixlore.dev>
References: <515392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515392#issuecomment-4365207909
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that systemd unit configuration is basically assumed public. So secret contents in `ExecStart=` (which is where commands for systemd-run end up) kinda just inherently doesn't make sense.

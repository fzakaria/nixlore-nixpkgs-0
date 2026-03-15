From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: continue deployment when the connection breaks during the switch
Date: Sun, 15 Mar 2026 15:02:14 +0000
Message-ID: <463029.c4063177434@nixpkgs.nixlore.dev>
In-Reply-To: <463029@nixpkgs.nixlore.dev>
References: <463029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463029#issuecomment-4063177434
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also seeing the issue with newlines not acting as carriage returns, as in @r-vdp's screenshot. Was this not noticed, or does it only happen under certain circumstances?

It doesn't happen for me somehow

> I think this should be reverted in the meantime.

The revert is already merged to `staging-nixos` (#499837)

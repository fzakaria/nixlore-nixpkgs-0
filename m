From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/switch: can't switch system using root account after #442756
Date: Tue, 30 Sep 2025 06:23:57 +0000
Message-ID: <447360.c3350148673@nixpkgs.nixlore.dev>
In-Reply-To: <447360@nixpkgs.nixlore.dev>
References: <447360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447360#issuecomment-3350148673
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this only happens when sudo-ing in the remote machine with `--ask-sudo-password`?

@jackrosenberg encountered this issue as well, IIRC?

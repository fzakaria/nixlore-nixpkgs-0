From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: use names of jobs instead of jobs
Date: Thu, 19 Nov 2026 10:29:09 +0000
Message-ID: <590279.c7006484734@nixpkgs.nixlore.dev>
In-Reply-To: <590279@nixpkgs.nixlore.dev>
References: <590279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590279#issuecomment-7006484734
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but we still want this change, since it makes evaluation cheaper. But I'd downgrade hydra first, then test eval, then merge this.

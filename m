From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: Doesn't build on aarch64-darwin since June 22nd
Date: Mon, 29 Jun 2026 14:21:40 +0000
Message-ID: <535545.c4833613202@nixpkgs.nixlore.dev>
In-Reply-To: <535545@nixpkgs.nixlore.dev>
References: <535545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535545#issuecomment-4833613202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last one which you linked was in cache already, apparently through a different Hydra job.  (I restarted the job and got a success instantly.)

Either way, this does look like an infra issue, and hopefully it's OK now.  I looked at latest evals for *-darwin `firefox` in all 3 supported branches and all looked green now.

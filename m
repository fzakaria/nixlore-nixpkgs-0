From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 18:09:54 +0000
Message-ID: <530106.c4673048281@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#issuecomment-4673048281
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This might lock some people out now if they are not careful. Like, my machines only have run0 for privilege escalation, no sudo, so when this PR gets to unstable, I will lose root access if I don't remember to enable run0.
> 
> Huh? `run0` always exists, and polkit wasn't being enabled by the run0 module before. All you need is polkit (which you had to have enabled explicitly before) and run0 starts working. I fail to see how disabling the module by default locks you out unless you rely on passwordless wheel

Ah right, we get run0 in any case from systemd. I should've actually read the module first, sorry.

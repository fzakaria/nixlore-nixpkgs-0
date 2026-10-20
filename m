From: "brohamgoham" <brohamgoham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grok-bot: init at 0.66.0
Date: Tue, 20 Oct 2026 18:58:31 +0000
Message-ID: <563360.c6298781970@nixpkgs.nixlore.dev>
In-Reply-To: <563360@nixpkgs.nixlore.dev>
References: <563360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563360#issuecomment-6298781970
X-GitHub-Login: brohamgoham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for picking this up and for the credit in the init commit. I'm closing my draft #558990 so reviewers have one PR to look at.
> 
> Upstream stable is now 0.72.0, build 6a17bb448f856a2390dd63ba42bf6e80e63b08fd. It still bundles Electron 42. `update.sh` gives these hashes:
> 
> * x86_64-linux: `sha256-95r/k+y5I8RM4kC0NczZG3FECBc4rm4gfpSrnq3XEN0=`
> * aarch64-linux: `sha256-fUOTK5JtTJ2BHiQCpHUtI5WycD1ZOj72q8C4pl4meCY=`
> 
> The recipe at 0.72.0 builds on x86_64-linux against nixos-unstable [09063bd](https://github.com/NixOS/nixpkgs/commit/09063bd1f2b36fd9fd793c36dfade7bd40a93dfc). auto-patchelf resolves every native module.
> 
> I'd like to co-maintain grok-bot. I can open a follow-up after this merges, or you can add two commits here: `maintainers: add dreamingcodes` (github `Dreaming-Codes`, githubId `10401566`) and `grok-bot: add dreamingcodes to maintainers`.
> 
> I used Grok Bot to check the new release and draft this comment. I reviewed it.

Yes lets comaintain - feel free to bump. I wont get to it till later tn

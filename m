From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.nvidiaPackages: fetch open kernel module sources from NVIDIA, move nvidia-modprobe into nvidiaPackages
Date: Thu, 24 Sep 2026 01:25:21 +0000
Message-ID: <566223.c5805789284@nixpkgs.nixlore.dev>
In-Reply-To: <566223@nixpkgs.nixlore.dev>
References: <566223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566223#issuecomment-5805789284
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Why do we want to fetch from nvidia over github?
> > 
> > 
> > We will still fetch from GitHub; NVIDIA’s servers will simply serve as an additional option. The main reason is that NVIDIA’s GitHub repository is not updated as promptly as its own servers.
> 
> If so we should do it unconditionally, without the `fetchOpenFromNvidia` toggle, if the hash always matches that is.

https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325835772

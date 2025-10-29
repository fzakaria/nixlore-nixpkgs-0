From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes: invalid IPv6 host
Date: Wed, 29 Oct 2025 13:18:59 +0000
Message-ID: <456143.c3461476662@nixpkgs.nixlore.dev>
In-Reply-To: <456143@nixpkgs.nixlore.dev>
References: <456143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456143#issuecomment-3461476662
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (I am assuming that an update to go triggers a rebuild of kubernetes packages)
> 
> Yes it does.
> 
> > Interesting, are there any test for the services.kubernetes that would have caught this regressions?
> 
> I'm gonna assume it needs to trigger the ipv6 case, does the test framework do that? Would be nice to have it!

I noticed this error in my CI, that just spin up a VM via qemu and run `kubeadm init` (simplified), no IPv6.

Similar to my setup above.

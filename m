From: "BenRaz123" <BenRaz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hardware.printers: add ensureClasses option
Date: Thu, 18 Jun 2026 15:16:22 +0000
Message-ID: <524127.c4743423112@nixpkgs.nixlore.dev>
In-Reply-To: <524127@nixpkgs.nixlore.dev>
References: <524127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524127#issuecomment-4743423112
X-GitHub-Login: BenRaz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @l0b0 should I add the option to add cups options (`-o x=y`) to classes?
> 
> I'm not familiar enough with CUPS to tell whether this would be useful. In very general terms, unless you already need this, or someone points out that they would need this for the feature to be useful, I'd rather start with the current, simpler, solution.

The reason I am proposing it is because `hardware.printers.ensurePrinters` has a [similar option](https://search.nixos.org/options?channel=unstable&query=hardware.printers.ensurePrinters.*.ppdOptions#show=option%253Ahardware.printers.ensurePrinters.*.ppdOptions) and I feel like it might be a good idea to mirror the `ensurePrinters` API as much as possible.

I agree that adding that option may be a little too much for this PR so I'm open to possibly writing it in a different PR after this one goes through.

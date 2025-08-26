From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Tue, 26 Aug 2025 07:46:51 +0000
Message-ID: <426875.c3223016135@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3223016135
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say it's fine to set it to `master`. But what do others think about this?
> 
> Hm... maybe we can let the user set the version on their own and give it the default value `master`?

I agree, we could expose an option to set it, say with `services.crowdsec.hub.branch`, that has a default value of `master`.

@TornaxO7 If you want to test with `DynamicUser`, you can also let me know/send me patches. I can try it out on weekends with my setup and report back.

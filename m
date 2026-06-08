From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bind: false positive with checkConfig
Date: Mon, 08 Jun 2026 07:11:22 +0000
Message-ID: <527921.c4646262488@nixpkgs.nixlore.dev>
In-Reply-To: <527921@nixpkgs.nixlore.dev>
References: <527921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527921#issuecomment-4646262488
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think that (b) would be a correct solution @datafoo? Would you still consider it a bug from a UX perspective?

Now that I know about the problem, I am ok with leaving the check enabled but I think it a changelog message would have helped as others suggested (https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4120936090, https://github.com/NixOS/nixpkgs/pull/501959#issuecomment-4121760084). I could not find one in the [NixOS 26.05 release notes](https://nixos.org/manual/nixos/stable/release-notes#sec-release-26.05). I do not know if it still possible to modify the release notes at this point.

Adding the message would be welcome.

But yes, ultimately it is a problem for people who do not know about this and it adds friction to the UX.

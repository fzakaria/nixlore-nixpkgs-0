From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: switch to kernel-bound systemd by default
Date: Mon, 30 Nov 2026 15:04:58 +0000
Message-ID: <569868.c7282400588@nixpkgs.nixlore.dev>
In-Reply-To: <569868@nixpkgs.nixlore.dev>
References: <569868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569868#issuecomment-7282400588
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius Are you planning to continue working on this or do you want someone else to pick it up?
> 
> I rebased it and adjusted it for >= 6.12 kernels in [7e4dc04](https://github.com/NixOS/nixpkgs/commit/7e4dc04538b7e05f31400a354f108e3413912e80), I think that's all it needs, you can cherry pick that if you want.

I don't want to send it immediately because I want to ensure we do not blow up everyone with it. We have to ensure that we have switched all systemd consumers to non-possibly-mass-rebuilding variants and reduce the amount of systemd that we will build in 2, 3, 4 copies. This is the goal of https://github.com/NixOS/nixpkgs/issues/569856.

If you want to push over it to rebase it, don't hesitate. I just don't want to press merge because I'm not confident yet enough of the consequences.

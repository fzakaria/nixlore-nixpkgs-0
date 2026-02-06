From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Fri, 06 Feb 2026 14:33:50 +0000
Message-ID: <477665.r3763448995@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#pullrequestreview-3763448995
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't this removing the `linuxKernel.kernels.linux_rpi1` attributes without replacement?

How about instantiating in the sections guarded with `optionalAttrs allowAliases` in the kernels.nix?

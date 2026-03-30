From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Mon, 30 Mar 2026 18:39:32 +0000
Message-ID: <504812.c4157289451@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4157289451
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm inclined to agree with @jmbaur here - my impression is that `aes` is generally the right thing to request as it allows the kernel to decide the correct optimized implementation, whereas `aes-generic` is a specific generic C implementation - but I also don't know what best practices are. Regardless, as is, the 7.0-rc kernels simply don't work with the standard LUKS setups, so IMO this should have priority tags added to it.

Linking issue: 
Resolves #501777

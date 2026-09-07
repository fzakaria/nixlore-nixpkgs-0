From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 7.1.10 -> 7.2.3
Date: Mon, 07 Sep 2026 00:59:37 +0000
Message-ID: <560274.c5563556827@nixpkgs.nixlore.dev>
In-Reply-To: <560274@nixpkgs.nixlore.dev>
References: <560274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560274#issuecomment-5563556827
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't be depending on the bot to do version bumps for kernels. It's fine as long as someone continues to do timely updates but if not we may need to remove this like we did for the hardened, lqx and rt variants.

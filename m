From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Mon, 13 Oct 2025 16:25:06 +0000
Message-ID: <448456.c3398200727@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3398200727
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know why you have hipblas and rocblas in graphics.extraPackages? I don't think anything in nixpkgs intends to be loading ROCm's BLAS libraries through the runtime impure drivers link so I'm curious if you copied that from some specific guide.

To be honest, I'm not sure where I got it from. I made that change over a year ago, in a commit where I replaced amdvlk with the mesa vulkan driver. I think having it there is not needed any more, and I can remove it again. Thanks for pointing it out!

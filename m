From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Mon, 13 Oct 2025 16:18:00 +0000
Message-ID: <448456.c3398178239@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3398178239
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know why you have hipblas and rocblas in graphics.extraPackages? I don't think anything in nixpkgs intends to be loading ROCm's BLAS libraries through the runtime impure drivers link so I'm curious if you copied that from some specific guide.

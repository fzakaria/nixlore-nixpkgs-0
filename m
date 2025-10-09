From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Thu, 09 Oct 2025 01:04:14 +0000
Message-ID: <439314.c3383695684@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3383695684
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably we need to swap `enableDefaultPie ? true,` to be conditional on some aspect of `stdenv.targetPlatform` to resolve this.

Do you have any examples of exotic targets that need adjusted other than mmixware?

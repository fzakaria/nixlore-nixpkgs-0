From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprojector: 3.1.0 -> 3.4.8 and unreadable text fix
Date: Sat, 15 Aug 2026 18:02:05 +0000
Message-ID: <451953.c5303527739@nixpkgs.nixlore.dev>
In-Reply-To: <451953@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953#issuecomment-5303527739
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it that the JVM sets a lower memory limit without this option?
>
> I think it would use up to 1/4 of system RAM by default. I don't really see a reason to explicitly set min./max. memory here..

Well, NASA's Blue Marble: Next Generation images are 86400x43200 pixels at full resolution, so 86400*43200*3byte > 11 GB in raw 3byte per pixel format. My computer has 32GB of memory, 32GB/4 = 8GB < 11GB. Real world use case and hardware :)

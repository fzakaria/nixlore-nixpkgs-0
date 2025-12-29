From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Mon, 29 Dec 2025 21:46:07 +0000
Message-ID: <440634.c3697608089@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3697608089
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried with an override (which is much trickier to get right because the package makes heavy use of the let statement), and it's currently not building...  I think the mistake is mine, because it's the libs path it's trying to check doesn't match what's in my build output (libs/lib64/intel vs libs/lib64/x86_64)...  I will probably try again later in the week.

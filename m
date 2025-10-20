From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] idris2: Move to by-name, clean-up, add `withPackages` helper, make unwrapped compiler
Date: Mon, 20 Oct 2025 20:34:57 +0000
Message-ID: <445120.c3423633503@nixpkgs.nixlore.dev>
In-Reply-To: <445120@nixpkgs.nixlore.dev>
References: <445120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445120#issuecomment-3423633503
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made them separate because when I was testing the wrapper logic, it looked like they were being included twice. This makes it easier to control when they are built and when they are included. The Idris2 build system makes it a little tricky to get everything only built once and only built when you want it, but I was able to coax it to do so.
> 
> 
> 
> They are built twice, though the first time is the bootstrap lib used to build the compiler, so they aren't actually the "final" libs. Since I change the built flags it only builds everything once now (except the compiler API, but I concede that). 

Cool. That sounds as good as I could expect.

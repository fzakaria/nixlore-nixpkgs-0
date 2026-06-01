From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: increase test timeout for testrwlock
Date: Mon, 01 Jun 2026 06:49:16 +0000
Message-ID: <526570.c4590201781@nixpkgs.nixlore.dev>
In-Reply-To: <526570@nixpkgs.nixlore.dev>
References: <526570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526570#issuecomment-4590201781
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm the timeout on my underpowered `aarch64-linux` builder

Details
```
Writer thread: 281474836107296
Reader Thread 281474808409952: starting up
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474799955808: starting up
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: starting up
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: starting up
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: starting up
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: starting up
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Writer Thread 281474836107296: ready to work
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474799955808: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474774593376: work done!
Reader Thread 281474766139232: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474808409952: work done!
Reader Thread 281474791501664: work done!
Reader Thread 281474799955808: work done!
Reader Thread 281474808409952: ready to work
Reader Thread 281474808409952: start work!
Reader Thread 281474783047520: work done!
Reader Thread 281474799955808: ready to work
Reader Thread 281474799955808: start work!
Reader Thread 281474791501664: ready to work
Reader Thread 281474791501664: start work!
Reader Thread 281474766139232: work done!
Reader Thread 281474774593376: work done!
Reader Thread 281474783047520: ready to work
Reader Thread 281474783047520: start work!
Reader Thread 281474766139232: ready to work
Reader Thread 281474766139232: start work!
Reader Thread 281474774593376: ready to work
Reader Thread 281474774593376: start work!
```

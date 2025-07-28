From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Mon, 28 Jul 2025 20:38:56 +0000
Message-ID: <427615.c3129708985@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3129708985
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In general, a `fooPhase` needs `runPhase preFoo` at the start and `runPhase postFoo` at the end. This is a limitation in the current phase framework of Nixpkgs, but it is what it is.
> 
> 🤔 I'm not sure if this is something I need to take action on, because I moved stuff to the `prePatch` phase as requested, but if it be more of a keep it in mind for any future packaging then I certainly will. And am grateful regardless!
> 

I should have spelled it out, but in any case I simply meant `installPhase` and `buildPhase`

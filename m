From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] llama-swap: 224 -> 240; nixos/llama-swap: share model cache with llama-cpp
Date: Thu, 16 Jul 2026 13:59:05 +0000
Message-ID: <541027.c4992765603@nixpkgs.nixlore.dev>
In-Reply-To: <541027@nixpkgs.nixlore.dev>
References: <541027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541027#issuecomment-4992765603
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> I'm happy with the name but the only equivalent I recall seeing gitMinimal off the top of my head is

I can invert it so that there is `llama-swap` and `llama-swap-full` that sets `withUI` to true.
but both patterns are popular:
https://search.nixos.org/packages?channel=unstable&query=*-minimal
https://search.nixos.org/packages?channel=unstable&query=*-full

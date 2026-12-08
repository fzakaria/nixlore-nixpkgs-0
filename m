From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfram-engine: update to 15.0.0
Date: Tue, 08 Dec 2026 06:40:27 +0000
Message-ID: <579097.c7508507382@nixpkgs.nixlore.dev>
In-Reply-To: <579097@nixpkgs.nixlore.dev>
References: <579097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579097#issuecomment-7508507382
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wolfram-engine.overrideAttrs (finalAttrs: prevAttrs: {
>   src = fetchurl {
>     name = prevAttrs.src.name;
>     url = "https://account.wolfram.com/dl/WolframEngine?version=${finalAttrs.version}&platform=Linux&downloadManager=false&includesDocumentation=false";
>     sha256 = prevAttrs.src.outputHash;
>   };
> })
> 
> This is actually working great with current nixpkgs.

Co-operate wiz the maintainer and give me a final conclusion plz...
It makes no sense for me to monitor this old, old pull request from second to second
Sorry for my offensive but I am really a bit angry now

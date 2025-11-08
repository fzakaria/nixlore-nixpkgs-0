From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.matlink-gpapi, python3Packages.gplaycli: cleanup, fix build dependency on old protoc
Date: Sat, 08 Nov 2025 11:09:20 +0000
Message-ID: <459332.c3506450228@nixpkgs.nixlore.dev>
In-Reply-To: <459332@nixpkgs.nixlore.dev>
References: <459332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459332#issuecomment-3506450228
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't we just drop all the gplay stuff? It is questionable whether 5 years old google play API still works, i don't see the worth in fixing this. Apparently its been broken since last year too...

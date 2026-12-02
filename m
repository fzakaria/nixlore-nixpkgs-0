From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: llvmPackages_21 -> llvmPackages_23
Date: Wed, 02 Dec 2026 03:59:29 +0000
Message-ID: <562683.c7334443619@nixpkgs.nixlore.dev>
In-Reply-To: <562683@nixpkgs.nixlore.dev>
References: <562683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562683#issuecomment-7334443619
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have some Deno fixes. I think that was it for the Clang 23 failures I had building my configs. There’s a fontconfig issue (https://github.com/NixOS/nixpkgs/pull/596410), but I don’t know if it’s related to the LLVM 23 upgrade or something else.

- https://github.com/NixOS/nixpkgs/pull/596420

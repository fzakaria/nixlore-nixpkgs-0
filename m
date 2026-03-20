From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-darcs: print status to stderr; fetchdarcs: --no-cache in sandbox
Date: Fri, 20 Mar 2026 14:25:17 +0000
Message-ID: <501607.c4098345239@nixpkgs.nixlore.dev>
In-Reply-To: <501607@nixpkgs.nixlore.dev>
References: <501607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501607#issuecomment-4098345239
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron I disabled the cache inside the sandbox but restored the cache in prefix. If we assume Darcs’s cache works as intended, it *should* be okay (& faster) to use the local cache, no? I can see an argument either side, but in the sandbox, it’s nothing but noise.

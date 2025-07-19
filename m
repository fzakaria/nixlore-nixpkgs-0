From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: 18beta1 -> 18beta2
Date: Sat, 19 Jul 2025 07:39:58 +0000
Message-ID: <426118.c3092016962@nixpkgs.nixlore.dev>
In-Reply-To: <426118@nixpkgs.nixlore.dev>
References: <426118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426118#issuecomment-3092016962
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course I forgot about the special case for beta1 wrt numa handling.

@ma27 can you test the build on [this machine](https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031680123) again? Just `postgresql_18` should be fine, it should have numa enabled by default and if upstream fixed it, it should pass.

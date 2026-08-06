From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Thu, 06 Aug 2026 19:59:06 +0000
Message-ID: <549380.c5208744324@nixpkgs.nixlore.dev>
In-Reply-To: <549380@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#issuecomment-5208744324
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Modifying rec to finalAttrs in the script, as well as wrapProgram to runHook

there seems to be no hook that wraps the executable to have bash and wget in it's path though. after building the package, i just get the original script with the shebang patched at most.

From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli 2.44.0 fix for build artifacts
Date: Fri, 10 Jul 2026 16:14:11 +0000
Message-ID: <540416.c4937275348@nixpkgs.nixlore.dev>
In-Reply-To: <540416@nixpkgs.nixlore.dev>
References: <540416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540416#issuecomment-4937275348
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should build in the build phases, would a `pnpm build:wrapper` work in the `postBuild` as that's the suggested build command by rixri, if not what you're currently doing but in the correct phase would suffice

Only reason I didnt do pnpm is because that fetches dependencies via network right? I just figured this would be bad for nixpkgs, but I can try that if you want, otherwise ill move part of this into postBuild?

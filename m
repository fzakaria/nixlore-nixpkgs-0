From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli 2.44.0 fix for build artifacts
Date: Fri, 10 Jul 2026 16:06:48 +0000
Message-ID: <540416.r4673070663@nixpkgs.nixlore.dev>
In-Reply-To: <540416@nixpkgs.nixlore.dev>
References: <540416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540416#pullrequestreview-4673070663
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should build in the build phases, would a `pnpm build:wrapper` work in the `postBuild` as that's the suggested build command by rixri, if not what you're currently doing but in the correct phase would suffice

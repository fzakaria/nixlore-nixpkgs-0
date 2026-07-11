From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_*: add additional CVEs to vulnerable versions
Date: Sat, 11 Jul 2026 23:58:29 +0000
Message-ID: <540440.c4949237692@nixpkgs.nixlore.dev>
In-Reply-To: <540440@nixpkgs.nixlore.dev>
References: <540440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540440#issuecomment-4949237692
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming that all consumers of pnpm within nixpkgs stay frozen and are for sure safe, users don't need to worry. But as packages are continuously updated and backported, there is a chance for a supply chain attack targeting these pnpm vulnerabilities and injecting some malicious code into build outputs and therefore making it all the way to end users' machines.

Now obviously this is unlikely, but not impossible. At the same time there could just as well be a supply chain attack targeting some library that is used at runtime anyway. Maybe we should get some inputs from other people here. I'll bring it up on Matrix.

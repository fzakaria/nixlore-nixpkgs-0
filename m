From: "byteflavour" <byteflavour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zitadel: 2.71.7 -> 4.20.3, zitadel-login: init at 4.20.3, protoc-gen-js: 3.21.4 -> 4.0.2
Date: Fri, 13 Nov 2026 22:57:34 +0000
Message-ID: <561044.c6867017166@nixpkgs.nixlore.dev>
In-Reply-To: <561044@nixpkgs.nixlore.dev>
References: <561044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561044#issuecomment-6867017166
X-GitHub-Login: byteflavour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped to 4.20.3, which fixes the eight advisories upstream published today (`4.0.0 - 4.20.2` affected, five of them high, for example [GHSA-3gwf-ph53-v73c](https://github.com/zitadel/zitadel/security/advisories/GHSA-3gwf-ph53-v73c), an authentication bypass in Login V2). The setup patch still applies unchanged. I re-ran the builds on x86_64-linux and aarch64-linux, the smoke tests, and the 2.71.7 upgrade test on 4.20.3, with the same results as on 4.20.2.

@dbalan, no worries, and thanks for checking.

(Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.)

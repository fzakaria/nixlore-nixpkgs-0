From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 08:11:34 +0000
Message-ID: <482651.c3803728470@nixpkgs.nixlore.dev>
In-Reply-To: <482651@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#issuecomment-3803728470
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked for me on all architectures! Just two minor nits:

- It would be nice to use `makeBinaryWrapper` instead of `makeWrapper`.
- We should ideally move the `postIntall` script into the main `installPhase` so that downstream users can more easily customize the install phase by overriding the pre/post hooks.

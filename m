From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/agda: Keep `passthru` in `mkDerivation`
Date: Thu, 27 Nov 2025 22:42:27 +0000
Message-ID: <465615.c3587441928@nixpkgs.nixlore.dev>
In-Reply-To: <465615@nixpkgs.nixlore.dev>
References: <465615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465615#issuecomment-3587441928
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd make me nervous to apply `recursiveUpdate` to attrsets that can contain arbitrary values, especially derivations.

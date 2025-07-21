From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] POC: automated linting of nixpkgs with rules files
Date: Mon, 21 Jul 2025 12:33:48 +0000
Message-ID: <427098.c3096562491@nixpkgs.nixlore.dev>
In-Reply-To: <427098@nixpkgs.nixlore.dev>
References: <427098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427098#issuecomment-3096562491
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think a framework for how to use this quickly and efficiently in nixpkgs, and some nixpkgs-specific documentation would help big-time. So many treewides are written with simple sed replacements, where ast-grep would be *so much better*.

From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.*: move env variables into env
Date: Mon, 25 May 2026 12:20:41 +0000
Message-ID: <523981.c4534204261@nixpkgs.nixlore.dev>
In-Reply-To: <523981@nixpkgs.nixlore.dev>
References: <523981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523981#issuecomment-4534204261
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, care to share your grep command (I'm interested in the part that ensures the variable is not nested inside an `env` attrset started on another line)?

I'm trying to find things that look like env variables outside of env with a nix expression in the repl but while it's found a lot it's definitely not 100% of nested / optional stuff.

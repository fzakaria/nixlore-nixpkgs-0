From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Fri, 09 Oct 2026 05:01:06 +0000
Message-ID: <543078.c6074618385@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#issuecomment-6074618385
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jfly I'm back with a much simplified implementation of the interactive mode. No more abstraction layers, alternatives' modeling, etc. Simple 1-pair implementation for the vnc server/viewer. Uses TigerVNC with Unix socket across the bind mount. Also included a test scenario proving the interactive viewer works for nspawn tests.

LOC wise, trimmed ~500 lines (almost half of the PR).

I hope it recoups some of the pain the previous version caused. Let me know if it's more digestible.

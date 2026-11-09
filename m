From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Mon, 09 Nov 2026 06:31:11 +0000
Message-ID: <569784.c6733825283@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6733825283
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the work on `0.43.1` in the meantime, that version finally switches to MCP2, but it also means its dependencies that themselves also depend on MCP need to be updated far enough that the process can use the same MCP version. The current blocker is `logfire` which is somewhat outdated in nixpkgs.

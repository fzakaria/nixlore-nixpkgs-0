From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-mcp: init at 5.1.0
Date: Mon, 06 Apr 2026 22:15:10 +0000
Message-ID: <503500.c4195305181@nixpkgs.nixlore.dev>
In-Reply-To: <503500@nixpkgs.nixlore.dev>
References: <503500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503500#issuecomment-4195305181
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: this is a bit hacky as it uses pre-built binaries instead of `buildGhidraExtension`, but that is because vibe-coders still haven't figured out ghidra moved from maven to gradle.

Yeah, since `ghidra-mcp` upstream uses Maven, I assumed using `buildGhidraExtension` was not really doable as-is and packaged the release ZIP directly

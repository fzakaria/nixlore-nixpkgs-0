From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: fix build for structuredAttrs
Date: Tue, 03 Feb 2026 12:18:24 +0000
Message-ID: <485586.c3840970951@nixpkgs.nixlore.dev>
In-Reply-To: <485586@nixpkgs.nixlore.dev>
References: <485586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485586#issuecomment-3840970951
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toGNUCommandLine` is apparently already deprecated.

How do I handle multiple arguments to the same flag, like `--prefix "PATH" ":" "<path>"` (with either `toCommandLineShellGNU` or `toCommandLine`)?
The examples are very unclear / do not cover this as far as I can see.

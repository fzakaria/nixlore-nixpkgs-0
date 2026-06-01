From: "marsiwiec" <marsiwiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] positron-bin: 2026.02.1-5 -> 2026.06.0-211
Date: Mon, 01 Jun 2026 18:02:01 +0000
Message-ID: <518396.c4595189126@nixpkgs.nixlore.dev>
In-Reply-To: <518396@nixpkgs.nixlore.dev>
References: <518396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518396#issuecomment-4595189126
X-GitHub-Login: marsiwiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @b-rodrigues, thanks for pointing this out! 

I tried tackling the darwin problems. I added dontFixup to the derivation (like vscode does), and switched the wrapProgram in the installPhase to makeShellWrapper to avoid modifying the .app bundle directly, maybe this will help. I cannot at this moment verify this on macOS so would be grateful for checking if this works.

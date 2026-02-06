From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chore: update claude code to 2.1.32
Date: Fri, 06 Feb 2026 07:32:25 +0000
Message-ID: <487413.c3858530190@nixpkgs.nixlore.dev>
In-Reply-To: <487413@nixpkgs.nixlore.dev>
References: <487413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487413#issuecomment-3858530190
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @0kenx thanks for helping out.  FYI there is an hint on how to make your lief easier updating:  https://github.com/NixOS/nixpkgs/blob/9b44c7098d23cc896cf863758f5bf79e1880fc88/pkgs/by-name/cl/claude-code/package.nix#L1-L4

Also, we like to upgrade claude-code, claude-code-bin and the vscode plugin in lockstep, as for example #487547 would do

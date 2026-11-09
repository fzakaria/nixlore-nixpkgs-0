From: "VanCoding" <VanCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode 1.144.0
Date: Mon, 09 Nov 2026 16:27:35 +0000
Message-ID: <584492.c6745321920@nixpkgs.nixlore.dev>
In-Reply-To: <584492@nixpkgs.nixlore.dev>
References: <584492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584492#issuecomment-6745321920
X-GitHub-Login: VanCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have another issue probably related to this: the copilot agent from the chat is not able to search files. it says "ripgrep exited with code 139". I've also tried `(vscode-fhs.override { useVSCodeRipgrep = true; })` but it doesn't work either.

Could there be a relation? Does anyone else have this issue?

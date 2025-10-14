From: "nmrshll" <nmrshll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Tue, 14 Oct 2025 19:15:51 +0000
Message-ID: <451800.c3403243983@nixpkgs.nixlore.dev>
In-Reply-To: <451800@nixpkgs.nixlore.dev>
References: <451800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451800#issuecomment-3403243983
X-GitHub-Login: nmrshll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[These changes](https://github.com/NixOS/nixpkgs/pull/451992) fixed a very similar issue from clang / keytar, that affected another vscode extension (rust-analyzer).
Seems like the main change was reverting to clang_20 on `aarch64-darwin`, since clang_21 seems to break the build for now

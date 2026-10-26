From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MiKTeX: Biber fails to run, missing libcrypt.so.1
Date: Mon, 26 Oct 2026 04:07:11 +0000
Message-ID: <579039.c6407989243@nixpkgs.nixlore.dev>
In-Reply-To: <579039@nixpkgs.nixlore.dev>
References: <579039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579039#issuecomment-6407989243
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

biber provided by miketex was indeed a script that download the real binary tool when needed, i will open a pr that replace biber in miketex with nixpkgs's one like aarch64-linux does.
See also https://github.com/NixOS/nixpkgs/blob/b95002873b2e7729af12c4f0e5b5ada35a5e3d9d/pkgs/by-name/mi/miktex/package.nix#L226-L230

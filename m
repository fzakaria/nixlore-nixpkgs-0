From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_pandoc_3.7.0.2_=E2=86=92_3.11?=
Date: Mon, 01 Jun 2026 07:13:41 +0000
Message-ID: <461018.c4590341982@nixpkgs.nixlore.dev>
In-Reply-To: <461018@nixpkgs.nixlore.dev>
References: <461018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461018#issuecomment-4590341982
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot use RStudio (maybe neither Quarto CLI) to render QMD to HTML now because it uses the option `--syntax-highlighting` only present in Pandoc 3.8 or later. It's a bit unfortunate that we cannot get this update before 26.05 release to fix this.

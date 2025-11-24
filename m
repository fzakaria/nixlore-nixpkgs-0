From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: add missing librsvg for fcitx5
Date: Mon, 24 Nov 2025 11:52:24 +0000
Message-ID: <451267.c3570422507@nixpkgs.nixlore.dev>
In-Reply-To: <451267@nixpkgs.nixlore.dev>
References: <451267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451267#issuecomment-3570422507
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Close in favor of #428697. As `librsvg` is already deep in dependency tree and won't noticeably affect closure size.

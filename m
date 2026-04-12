From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Sun, 12 Apr 2026 21:45:52 +0000
Message-ID: <498887.c4232809615@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4232809615
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kaynetik I figured the implementation used systemd unconditionally, which won't work on macOS. Is that the reason for your crash? The daemon is now disabled on macOS by default. Can you try with the latest changes again?

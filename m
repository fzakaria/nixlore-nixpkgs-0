From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwl: fix extraSessionCommands
Date: Tue, 22 Sep 2026 15:13:08 +0000
Message-ID: <451077.c5779017551@nixpkgs.nixlore.dev>
In-Reply-To: <451077@nixpkgs.nixlore.dev>
References: <451077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451077#issuecomment-5779017551
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/563341 seems like a much simpler approach, but does not yet touch `extraSessionCommands`. Would it make sense to move `extraSessionCommands` into `dwl -s`?

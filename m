From: "MCSeekeri" <MCSeekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xmcl: init at 0.59.1
Date: Sat, 11 Jul 2026 04:41:49 +0000
Message-ID: <537020.c4942465095@nixpkgs.nixlore.dev>
In-Reply-To: <537020@nixpkgs.nixlore.dev>
References: <537020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537020#issuecomment-4942465095
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried packaging XMCL, but ran into a jq issue. There was already a related [pull request](https://github.com/NixOS/nixpkgs/pull/501300) in Nixpkgs, but it was closed.
In addition, if you package XMCL from source, some features will be unavailable due to a missing CurseForge API key. So, in my opinion, using an ASAR file with the system’s Electron might be a viable solution.
Here’s a simple packaging [example](https://github.com/MCSeekeri/NUR/blob/master/pkgs/xmcl-bin/default.nix).

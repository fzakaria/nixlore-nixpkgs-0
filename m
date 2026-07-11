From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable MemoryDenyWriteExecute when lua with luajit is enabled
Date: Sat, 11 Jul 2026 19:32:05 +0000
Message-ID: <540563.c4948480122@nixpkgs.nixlore.dev>
In-Reply-To: <540563@nixpkgs.nixlore.dev>
References: <540563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540563#issuecomment-4948480122
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In which situation does this happen? it already disables MemoryDenyWriteExecute when a module disables it, which the nginxModules.lua module already does, and lua.enable always imports nginxModules.lua.

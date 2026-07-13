From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] domoticz: 2024.7 ->2026.2-unstable-2026-07-09 + add lenny as maintainer
Date: Mon, 13 Jul 2026 19:44:11 +0000
Message-ID: <539060.c4961960335@nixpkgs.nixlore.dev>
In-Reply-To: <539060@nixpkgs.nixlore.dev>
References: <539060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539060#issuecomment-4961960335
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

normally one would use `patches` or `applyPatches`, but with `fetchSubmodules` it is not that easy. Consider using the `{version}-unstable-{date}` schema and set the rev to this commit

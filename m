From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaossl: mark broken for lua 5.5
Date: Sun, 10 May 2026 14:42:51 +0000
Message-ID: <517070.c4415555075@nixpkgs.nixlore.dev>
In-Reply-To: <517070@nixpkgs.nixlore.dev>
References: <517070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517070#issuecomment-4415555075
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream request was not merged and seems to be from external contributor. If the library doesn't support 5.5 it's not our responsibility to add support for it the same way that if there is a bug in the library we dont have to fix it. Please just mark it as broken and it makes things easier for everyone. If someone wants to have 5.5 support he can apply the patch.

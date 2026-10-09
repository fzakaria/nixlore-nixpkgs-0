From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaffi-tkl: init at 1.0.5-2
Date: Fri, 09 Oct 2026 13:43:08 +0000
Message-ID: <571427.c6082139175@nixpkgs.nixlore.dev>
In-Reply-To: <571427@nixpkgs.nixlore.dev>
References: <571427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571427#issuecomment-6082139175
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... the  maintained fork of the archived luaffifb,

I was confused whether this was a typo but the luarocks package `luaffi` forwards to https://github.com/facebookarchive/luaffifb so you were right all along.
luaffib has been archived since January 2022 so ~2021 :) maybe we can get rid of it and have `luaffi = luaffi-tkl`. 
This impacts ljsyscall / weechat script.

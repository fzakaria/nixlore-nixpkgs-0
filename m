From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lua 5.4 is end of life
Date: Sat, 03 Oct 2026 12:40:52 +0000
Message-ID: <569726.c5969260028@nixpkgs.nixlore.dev>
In-Reply-To: <569726@nixpkgs.nixlore.dev>
References: <569726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569726#issuecomment-5969260028
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Scrumplex as in the linked comments, lua is a bit of a peculiar case as each version is its own language. I think we should keep lua 5.4, as well as 5.3 etc. Maybe we can disable caching for 5.2,5.3,5.4 though. I dont think it amounts for a lot.

> However I do support moving pkgs.lua to lua5_5

as mentioned in the linked topic, I would merge such a PR

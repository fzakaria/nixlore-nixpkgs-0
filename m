From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: build `linux` target
Date: Fri, 30 Jan 2026 15:09:19 +0000
Message-ID: <485353.c3824236654@nixpkgs.nixlore.dev>
In-Reply-To: <485353@nixpkgs.nixlore.dev>
References: <485353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485353#issuecomment-3824236654
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.lua.org/manual/5.5/readme.html mentions
`lua.c loads 'readline' dynamically `.

I've just tested the 5.5 REPL and it seems to be able to load readline just fine

From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: 1.4.5.0 -> 1.4.5.3
Date: Mon, 02 Feb 2026 15:34:07 +0000
Message-ID: <485637.c3835920637@nixpkgs.nixlore.dev>
In-Reply-To: <485637@nixpkgs.nixlore.dev>
References: <485637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485637#issuecomment-3835920637
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we want to avoid pulling in dependencies on these extra libraries, we could disable all the features of the SDL3 build (and verify the server package still works).

Just my 2 cents: the default SDL3 build in nixpkgs is quite heavy and will blow up closure size of this package from ~80MB to nearly 1GB. If you are concerned about the memory footprint then the solution above would be effective.

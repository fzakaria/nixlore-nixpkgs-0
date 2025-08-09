From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: libstdc++.so.6: cannot open shared object file when using bash tool
Date: Sat, 09 Aug 2025 08:56:32 +0000
Message-ID: <432051.c3170506762@nixpkgs.nixlore.dev>
In-Reply-To: <432051@nixpkgs.nixlore.dev>
References: <432051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432051#issuecomment-3170506762
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tried to test this but there's still a reference to stdenvNoCC on line 138, it won't build. On mobile so can't easily edit the patch. I'll give it a try later if noone's tested yet.

Thanks, I edited the patch. Should work now.

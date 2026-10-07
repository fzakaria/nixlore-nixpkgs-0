From: "emily-lavender" <emily-lavender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fennel discussion: Should Fennel be packaged individually or as a Lua Package?
Date: Wed, 07 Oct 2026 21:54:33 +0000
Message-ID: <506834.c6047620926@nixpkgs.nixlore.dev>
In-Reply-To: <506834@nixpkgs.nixlore.dev>
References: <506834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506834#issuecomment-6047620926
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Sorry I've been inactive for a while. I'm going to look at this now, given the other PR trying to change lua versions. The strange thing here is that fennel likes to be a plain lua script with a lua shebang, while LuaRocks wraps the actual lua script in a wrapper, leading to the weird workaround seen in deps-fnl. There is also the binary version of fennel, but this gives the disadvantage of having a less patchable output and being system-specific. I will update you on how this branch goes.

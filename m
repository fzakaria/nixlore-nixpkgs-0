From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.21.1 -> 0.22.0
Date: Sun, 02 Aug 2026 03:44:40 +0000
Message-ID: <547295.c5155053507@nixpkgs.nixlore.dev>
In-Reply-To: <547295@nixpkgs.nixlore.dev>
References: <547295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547295#issuecomment-5155053507
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, i just tried this and it doesnt work like that, sadly didnt check this specific part of it before, but intead of `throw` we should have used `warnAlias` for the aliases.nix file i believe, that way it would have been a warning, one that could have been replaced by a throw on unstable. 

Not sure how we proceed here exactly, if at all. Because if we make it a warnAlias on stable instead of a throw than the branches will drift apart, and im not sure what the resolution process is for something like that, and if its worth the hassle or even possible from our position.

From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Tue, 10 Mar 2026 00:23:07 +0000
Message-ID: <464258.c4027778389@nixpkgs.nixlore.dev>
In-Reply-To: <464258@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#issuecomment-4027778389
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How can I mark it as broken for Darwin? I thought `meta.broken` was just a true/false value for all supported platforms...?
> 
> It is a boolean, we can add logic to it. Actually all kinds of logic based on features, platform or so.

Yeah, that works for Darwin - good shout! Pushed.

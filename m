From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Thu, 26 Nov 2026 14:17:45 +0000
Message-ID: <592026.c7194582346@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7194582346
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about adding some way to override this, in case we do need ipv6 for a test?

Would it be sufficient for the package to add `dotnetCheckFlags = [ "--environment:DOTNET_SYSTEM_NET_DISABLEIPV6=" ]` or `=0`?

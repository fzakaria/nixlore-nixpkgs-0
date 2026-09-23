From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.9.1 -> 1.9.2
Date: Wed, 23 Sep 2026 17:45:06 +0000
Message-ID: <566224.c5799914387@nixpkgs.nixlore.dev>
In-Reply-To: <566224@nixpkgs.nixlore.dev>
References: <566224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566224#issuecomment-5799914387
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes are fine and I already did the backport manually and tested that it works.

NeoChat works fine as a client, but Element X on Android is triggering the below bug.  
This only affects servers with a state carried forward from the original conduit.  Other clients continue to work fine and Element X can even send messages, but it no longer receives new messages.

https://github.com/matrix-construct/tuwunel/issues/598

I don't know what to do here.  I think this is fine to have in unstable because that should just track upstream, but I'm hesitant to break people running on 26.05.

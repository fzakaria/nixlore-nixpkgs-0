From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Sun, 22 Mar 2026 10:28:08 +0000
Message-ID: <494583.c4105961134@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4105961134
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for pulling in the ceph dashboard module test changes.

I'm happy to have them, so thank you for writing them!
Those tests may need to move to one of the different tests at some point since the single node test is using Filestore rather than Bluestore (which has been unsupported since Reef, and may be dropped in the future).
However there's also #420491 which I hope to get around to at some point, so streamlining tests is on the list, no need to worry about moving things from one test to another just yet.

I'll be happy to have Tentacle packaged and shipped in a state that works for everyone using it, and with the changes that make it easier to add any patches or overridden versions in the future.

Thanks again to everyone who helped with this by the way.

From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Create user `containers`
Date: Fri, 26 Sep 2025 00:00:10 +0000
Message-ID: <444449.c3336282387@nixpkgs.nixlore.dev>
In-Reply-To: <444449@nixpkgs.nixlore.dev>
References: <444449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444449#issuecomment-3336282387
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/podman/discussions/13728#discussioncomment-12966981

I don't agree that it's the "always recommended or default way" what I can understand it might be looking like it because it's the accepted answer. From my POV it is one of the ways with pro's and cons as always. The comment I linked lay's out the pro's and cons for having separate non-root user per container/service which would even do more separation but comes at cost of storage and possibly maintenance/complexity cost.

So it really comes done to your use-case and thread-level, which should give you the indication which tradeoff you are willing to-do. 

But so far I don't see the need/reason to change the podman-module to make this a default/option because it's specific to ones setup. What I can see others benefiting adding your use-case and findings to the wiki-page:

https://wiki.nixos.org/wiki/Podman

So it can be found easily if they have the same issue or use-case. Let me know if I missed something important, I'm not deep into the topic anymore.

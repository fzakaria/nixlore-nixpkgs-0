From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.syncthing-folders: avoid IFD
Date: Thu, 02 Apr 2026 13:53:30 +0000
Message-ID: <505674.c4178060671@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674#issuecomment-4178060671
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Checking the reproducibility of the config files is out of scope for the test so I would remove them, it also appears that they are not referenced (let me know if I got it wrong)

Agreed, and done.

> also nitpick: since `idA` `idB` and `idC` contain key, cert and id, I would rename them `nodeA` `nodeB` and `nodeC` instead

I started on this, got lost shaving yaks, and ended up with a much bigger refactor to (a) make the node configurations less repetitive and (b) group the configuration for each folder together across all three test nodes, as I think that makes it easier to see what each folder is being used to test.

*Edit*: but I'm not at all convinced the refactor is a good idea, so I'm re-requesting a review in the hope of an opinion on whether this is actually clearer, or if I should just make the minimal change but change the `id*` variable names.

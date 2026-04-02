From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.syncthing-folders: avoid IFD
Date: Thu, 02 Apr 2026 09:46:24 +0000
Message-ID: <505674.r4049564648@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674#pullrequestreview-4049564648
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch!

There are other 6 tests that store private keys so I think it's an acceptable solution.

The certificates will expire in 20 years so I suppose it won't be a burden to renew them 😆 

Checking the reproducibility of the config files is out of scope for the test so I would remove them, it also appears that they are not referenced (let me know if I got it wrong)

also nitpick: since `idA` `idB` and `idC` contain key, cert and id, I would rename them `nodeA` `nodeB` and `nodeC` instead

Reviewed-by: zarelit <zarelit@users.noreply.github.com>

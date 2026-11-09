From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] haskellPackages: disable tests on platforms where inspection-testing is unsupported
Date: Mon, 09 Nov 2026 13:52:22 +0000
Message-ID: <582880.r5826804452@nixpkgs.nixlore.dev>
In-Reply-To: <582880@nixpkgs.nixlore.dev>
References: <582880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582880#pullrequestreview-5826804452
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Probably a good change, but like this it would mean that we now have to hand-maintain a list of packages that use `inspection-testing` somewhere. Is there a general way to do this in the haskell framework somehow?

(Sorry for the noise, I used the new Github PR overview feature and didn't see the other comments)

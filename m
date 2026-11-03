From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Tue, 03 Nov 2026 00:15:27 +0000
Message-ID: <582349.c6591881982@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#issuecomment-6591881982
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The security aspect makes sense. So will leave this in draft state until rocksdb pull request is merged.

On another note, since tests are no longer published upstream [1]. I was able to cleanup the module by removing all of the `checkPhase` related code.

[1] https://stalw.art/blog/protecting-stalwart/

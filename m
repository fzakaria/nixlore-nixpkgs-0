From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: modernize; add faukah to maintainers
Date: Tue, 21 Jul 2026 10:49:33 +0000
Message-ID: <544007.c5033046380@nixpkgs.nixlore.dev>
In-Reply-To: <544007@nixpkgs.nixlore.dev>
References: <544007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544007#issuecomment-5033046380
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

'strictDeps' is enabled by default for 'buildRustPackage', so no need to
specify that manually.

Otherwise LGTM.

Oh, and this is more of a general thing, but I was intentionally waiting
for r-ryantm to bump the version which, admittedly, can take a while but
allows immediately merging the PR afterwards. The last patch was sitting
around for like a month before getting applied. Since you also added
other changes that doesn't really apply here, just saying.

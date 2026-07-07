From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchCargoVendor: make crates.io URL configurable
Date: Tue, 07 Jul 2026 11:52:00 +0000
Message-ID: <537057.c4903463161@nixpkgs.nixlore.dev>
In-Reply-To: <537057@nixpkgs.nixlore.dev>
References: <537057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537057#issuecomment-4903463161
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the diff of this PR could conflict with PR #538272

To resolve the merge conflicts, one should add `"env"` to the `priorityArgs` list defined in PR #538272 (renamed from `removedArgs`), and add `"cratesMirrorUrl"` to `excludeDrvArgNames`.

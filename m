From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: de-duplicate git sources by selector
Date: Mon, 23 Mar 2026 20:20:39 +0000
Message-ID: <501979.c4113452339@nixpkgs.nixlore.dev>
In-Reply-To: <501979@nixpkgs.nixlore.dev>
References: <501979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501979#issuecomment-4113452339
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, we can automatically deduplicate, but is that what we really want? Why should we give one of the revisions priority over the other? They are not the same.

Also: did this work before https://github.com/NixOS/nixpkgs/pull/387337 ? I fail to imagine how it could have been broken because of it.

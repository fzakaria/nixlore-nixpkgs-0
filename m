From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: build from source
Date: Wed, 29 Oct 2025 07:36:44 +0000
Message-ID: <442910.c3460199056@nixpkgs.nixlore.dev>
In-Reply-To: <442910@nixpkgs.nixlore.dev>
References: <442910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442910#issuecomment-3460199056
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I did a bunch of changes, including a script to generate all the hashes automatically and removing all IFD. Currently nextcloud31 builds as-is, nextcloud32 unfortunately doesn't due to a bunch of problems with package-lock.json.
I think for reviewing it's enough to have nextcloud31 building correctly for now, but of course nextcloud32 must be buildable as well, before merging this.

From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 1.24.0 -> 2.5.0
Date: Sun, 24 Aug 2025 19:37:54 +0000
Message-ID: <436555.r3149484665@nixpkgs.nixlore.dev>
In-Reply-To: <436555@nixpkgs.nixlore.dev>
References: <436555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436555#pullrequestreview-3149484665
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMO this isn't as easy. This makes upgrading quite hard as it requires an update directly with the OS upgrade. This isn't a sensible way for an important software like a database. Also the NixOS module requires changes as ferretdb doesn't support sqlite anymore (this is the most obvious thing to me, there are probably others).

I propose a seperate `ferretdb_2` package and adding a switch based on the used version in the module and warnings to upgrade.

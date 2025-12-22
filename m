From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndjbdns: drop
Date: Mon, 22 Dec 2025 22:10:30 +0000
Message-ID: <472215.c3684346496@nixpkgs.nixlore.dev>
In-Reply-To: <472215@nixpkgs.nixlore.dev>
References: <472215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472215#issuecomment-3684346496
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is good idea to remove this package from nixpkgs for the following reasons:

* The upstream repository has disappeared
* The project has been unmaintained since 2014
* Many distributions stopped shipping `ndjbdns` a long time ago
* No nixpkgs maintainer for this package since 2022 (commit 246a4998764cb0f50d7918431658bea9ed36c67f)

References from other distributions:

* Fedora package status: https://src.fedoraproject.org/rpms/ndjbdns
* Repology overview: https://repology.org/project/ndjbdns/versions

Given the lack of maintenance, upstream removed, and security concerns, I think removing this package from nixpkgs seems reasonable.

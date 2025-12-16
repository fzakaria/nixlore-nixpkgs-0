From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmocka: 1.1.8 -> 2.0.1
Date: Tue, 16 Dec 2025 14:37:20 +0000
Message-ID: <467954.c3660881462@nixpkgs.nixlore.dev>
In-Reply-To: <467954@nixpkgs.nixlore.dev>
References: <467954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467954#issuecomment-3660881462
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: we might better be careful here.  With Knot Resolver this bump [broke](https://gitlab.nic.cz/knot/knot-resolver/-/merge_requests/1772) usage of cmocka's deprecated APIs.  There might be other cases like that.

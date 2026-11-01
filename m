From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libarchive: a null pointer dereference vulnerability exists in the acl parser of libarchive
Date: Sun, 01 Nov 2026 14:36:27 +0000
Message-ID: <507927.c6559382207@nixpkgs.nixlore.dev>
In-Reply-To: <507927@nixpkgs.nixlore.dev>
References: <507927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507927#issuecomment-6559382207
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 3.8.8 (https://github.com/mmatuska/libarchive/commit/5f7025543205106d64081cbafd8c345bf859b86f). libarchive is on 3.8.9 on stable and unstable.

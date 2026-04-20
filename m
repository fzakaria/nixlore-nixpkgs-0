From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.licenses: add compound licenses
Date: Mon, 20 Apr 2026 13:34:42 +0000
Message-ID: <468378.c4281205234@nixpkgs.nixlore.dev>
In-Reply-To: <468378@nixpkgs.nixlore.dev>
References: <468378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468378#issuecomment-4281205234
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this include any breaking changes? The pure additions should be backported to 25.11 so expressions can be portable across Nixpkgs versions.

It should not, but it would probably be good if someone did a double-check on this to make sure I did not miss anything regarding that. 

Edit: Maybe if some did some weird mapping on `lib.licenses`?

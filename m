From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: update AppArmor policies
Date: Wed, 01 Oct 2025 09:09:04 +0000
Message-ID: <443245.c3355421428@nixpkgs.nixlore.dev>
In-Reply-To: <443245@nixpkgs.nixlore.dev>
References: <443245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443245#issuecomment-3355421428
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. With nix there would be naming conflicts. Adding some hash to the profile names sounds like extra complexity with no benefit to the status quo. => I now think we should **not** add profile names.

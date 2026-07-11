From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Sat, 11 Jul 2026 00:34:56 +0000
Message-ID: <540555.c4940787904@nixpkgs.nixlore.dev>
In-Reply-To: <540555@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#issuecomment-4940787904
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this has the unfortunate side effect of making celestia functionally unfree by association with the data, but it can't launch if no star data is found, so I think it has to be done.

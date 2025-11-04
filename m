From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Tue, 04 Nov 2025 23:42:07 +0000
Message-ID: <458308.c3488407314@nixpkgs.nixlore.dev>
In-Reply-To: <458308@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#issuecomment-3488407314
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw i was looking through cmake fixes this evening already and would have accepted this PR and merged it after some basic testing. `getdp` is a leaf package that has been broken for a bit without anyone (other than iedame now) actually caring. The fallout even if i had overlooked some use case would have been small, the changes done reasonable. But alas i won't force a reopen+merge after this, doesn't feel right. The consideration might have been different if people were significantly relying on this, but i can't see that.

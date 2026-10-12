From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {dftd4,multicharge,simple-dftd3}: allow ILP64 math
Date: Mon, 12 Oct 2026 09:05:22 +0000
Message-ID: <571347.c6121128237@nixpkgs.nixlore.dev>
In-Reply-To: <571347@nixpkgs.nixlore.dev>
References: <571347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571347#issuecomment-6121128237
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more closely at tblite, it actually does interestingly not work with ILP64 without source code patches. The patches are more or less straight forward, but out of the box, it actually legitimately segfaults. I suppose in that case it is maybe better to drop ILP64 for TBLite, as it is not supported upstream?

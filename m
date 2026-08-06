From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.1.2 -> 1.2.2
Date: Thu, 06 Aug 2026 16:56:54 +0000
Message-ID: <529124.c5207623360@nixpkgs.nixlore.dev>
In-Reply-To: <529124@nixpkgs.nixlore.dev>
References: <529124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529124#issuecomment-5207623360
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stable is on 1.0.13 however 1.0.13 -> 1.1.0 already had breaking changes in the DB, thus being ineligible for backporting.
You can still use the solution above to pull in the changes once it hits unstable and gets cached properly. (you just have to use a different revision)

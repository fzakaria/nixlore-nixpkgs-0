From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: 1.3.3 -> 1.3.5
Date: Thu, 23 Apr 2026 06:53:59 +0000
Message-ID: <512652.c4302303598@nixpkgs.nixlore.dev>
In-Reply-To: <512652@nixpkgs.nixlore.dev>
References: <512652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512652#issuecomment-4302303598
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like they replaced pkgctl with a new pkgcli in 1.3.4. I guess we will only backport the patches to 25.11 to avoid potential breakage.

Edit: actually pkgctl was an optional feature in 1.3.3. As we didn't explicitly enable it there, we can probably just backport it.

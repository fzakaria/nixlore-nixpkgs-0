From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.41.0 -> 0.42.0
Date: Fri, 05 Jun 2026 08:47:08 +0000
Message-ID: <528052.c4629734113@nixpkgs.nixlore.dev>
In-Reply-To: <528052@nixpkgs.nixlore.dev>
References: <528052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528052#issuecomment-4629734113
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe mark them as `broken` then since this a known breakage and not something we can fix unless upstream supports the newer `jj`?

Or, alternatively, maybe just disable the failing tests and pray that it'll work fine despite a test failing?

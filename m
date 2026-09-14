From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: CVE-2026-12087
Date: Mon, 14 Sep 2026 17:18:34 +0000
Message-ID: <563113.c5667873872@nixpkgs.nixlore.dev>
In-Reply-To: <563113@nixpkgs.nixlore.dev>
References: <563113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563113#issuecomment-5667873872
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, an updated version of Socket from CPAN could be injected using the `vendoredPerlDistributions` list which exists for this purpose... but I won't generally recommend this approach in 26.05 as it would make future backports even more complex.

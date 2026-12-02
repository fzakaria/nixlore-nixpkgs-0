From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-26.05] matrix-continuwuity_latest: fix build with stable's rustc
Date: Wed, 02 Dec 2026 18:34:36 +0000
Message-ID: <596712.c7354819115@nixpkgs.nixlore.dev>
In-Reply-To: <596712@nixpkgs.nixlore.dev>
References: <596712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596712#issuecomment-7354819115
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you could also use `rustPackages_1_100.rustPlatform.buildRustPackage`, which is not something we advertise but does exist for security updates like this which require new rust versions

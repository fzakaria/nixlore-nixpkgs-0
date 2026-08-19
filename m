From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxysql: drop
Date: Wed, 19 Aug 2026 15:18:22 +0000
Message-ID: <554065.c5344178561@nixpkgs.nixlore.dev>
In-Reply-To: <554065@nixpkgs.nixlore.dev>
References: <554065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554065#issuecomment-5344178561
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like upstream started work on PCRE2 support, which is good.

Because of the complexity of the build script, having this package live in nixpkgs without a maintainer is still an issue that’s worth discussing. The package does have OCI images available, so nixpkgs is not a requirement for NixOS users.

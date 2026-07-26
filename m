From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka-{core,s3-encryption}: allow crypton 1.1
Date: Sun, 26 Jul 2026 14:04:19 +0000
Message-ID: <545908.r4781903387@nixpkgs.nixlore.dev>
In-Reply-To: <545908@nixpkgs.nixlore.dev>
References: <545908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545908#pullrequestreview-4781903387
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

May be good to override core and encryption with `memory = self.ram` to avoid an unnecessary dependency.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>

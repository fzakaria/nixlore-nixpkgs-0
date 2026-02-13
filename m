From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Fri, 13 Feb 2026 19:40:35 +0000
Message-ID: <453273.c3899072467@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-3899072467
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of including build support for FIPS for testing, but including OpenSSL 3.1.2 ATM with many unfixed CVEs seams not like the right choice (https://openssl-library.org/news/fips-cve/index.html). Please also note, that you need to use a OpenSSL library build with a fixed hash of the .so file, when doing FIPS certification. So you'll likely want to include some fixed externally build shared object when doing this.

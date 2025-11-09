From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add enableFIPS feature
Date: Sun, 09 Nov 2025 08:56:32 +0000
Message-ID: <453273.c3507736564@nixpkgs.nixlore.dev>
In-Reply-To: <453273@nixpkgs.nixlore.dev>
References: <453273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453273#issuecomment-3507736564
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already stated above, not every version of OpenSSL is also FIPS validated. Please at least state this in comments, that users should double check on the OpenSSL and NIST website, when doing more than testing or non-approved usage with the FIPS provider.

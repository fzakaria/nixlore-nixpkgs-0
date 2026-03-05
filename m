From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security review team
Date: Thu, 05 Mar 2026 14:47:03 +0000
Message-ID: <494349.c4005588432@nixpkgs.nixlore.dev>
In-Reply-To: <494349@nixpkgs.nixlore.dev>
References: <494349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494349#issuecomment-4005588432
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The term "security-critical package" has already been used in `pkgs/README.md` to notably include things like web browsers. It is a different scope than what it is defined here, we might want to adjust the documentation or the term used here to avoid the confusion. The list of packages defined here is a subset of what's defined in the existing README in my opinion.

Quick note on the list: it might make sense to also add `nftables` and the code related to the `security.wrappers`

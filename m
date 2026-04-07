From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsdist: 2.0.2 -> 2.0.3
Date: Tue, 07 Apr 2026 21:47:51 +0000
Message-ID: <507601.c4202400663@nixpkgs.nixlore.dev>
In-Reply-To: <507601@nixpkgs.nixlore.dev>
References: <507601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507601#issuecomment-4202400663
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might also want to remove h2o from the package as it's no longer supported as an HTTP 2.0 implementation by dnsdist. https://github.com/PowerDNS/pdns/pull/16723

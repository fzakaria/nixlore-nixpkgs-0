From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages_3_4.nokogiri: use llvmPackages_19.stdenv
Date: Fri, 10 Oct 2025 13:29:39 +0000
Message-ID: <450512.r3323514530@nixpkgs.nixlore.dev>
In-Reply-To: <450512@nixpkgs.nixlore.dev>
References: <450512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450512#pullrequestreview-3323514530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think this should be done in gem-config.nix.  This is the wrong layer, because it won't fix packages that use other entrypoints e.g. bundlerApp.

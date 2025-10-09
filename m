From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic: fix install step on Darwin
Date: Thu, 09 Oct 2025 22:30:30 +0000
Message-ID: <449620.c3387678220@nixpkgs.nixlore.dev>
In-Reply-To: <449620@nixpkgs.nixlore.dev>
References: <449620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449620#issuecomment-3387678220
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame the 16-18 "failed to build" packages are due to a failed `rubyPackages.nokogiri` build that forcibly exits `nixpkgs-review`. See https://github.com/nixos/nixpkgs/issues/449970

python3Packages.gruut was failing before this PR (due to indirect dependence on nokogiri): https://hydra.nixos.org/eval/1819191?filter=gruut&compare=1819184&full=

The other packages are downstream of gruut.

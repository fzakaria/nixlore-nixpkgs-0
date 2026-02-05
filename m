From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torcs: make it build on hydra, clean up derivation
Date: Thu, 05 Feb 2026 12:00:03 +0000
Message-ID: <487209.c3853189772@nixpkgs.nixlore.dev>
In-Reply-To: <487209@nixpkgs.nixlore.dev>
References: <487209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487209#issuecomment-3853189772
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its hydraPlatforms is empty because most of the package is a bunch of data (we are talking half a gig compressed), and nobody has got around to splitting `datainstall` into a separate non-cached derivation.

From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.typed-argparse
Date: Mon, 03 Aug 2026 14:52:55 +0000
Message-ID: <548842.c5167955519@nixpkgs.nixlore.dev>
In-Reply-To: <548842@nixpkgs.nixlore.dev>
References: <548842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548842#issuecomment-5167955519
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python313Packages.typed-argparse` was broken by #530773. It looks like the asserts in the typed-argparse library are quite fragile, and the error text changed between Python 3.14.5 and 3.14.6, and between 3.13.13 and 3.13.14.

From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: modernize, add self as maintainer
Date: Tue, 04 Nov 2025 15:54:37 +0000
Message-ID: <458321.c3486718479@nixpkgs.nixlore.dev>
In-Reply-To: <458321@nixpkgs.nixlore.dev>
References: <458321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458321#issuecomment-3486718479
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Locally checking that test fails in the same way even on master and it's being reworked in #458193, so I don't think this PR is what's causing the failure.

The hydra build also seems to be broken: https://hydra.nixos.org/build/311420546

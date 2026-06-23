From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amf-headers: package build speedup
Date: Tue, 23 Jun 2026 13:31:19 +0000
Message-ID: <534562.r4553738465@nixpkgs.nixlore.dev>
In-Reply-To: <534562@nixpkgs.nixlore.dev>
References: <534562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534562#pullrequestreview-4553738465
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The better way would be to use sparseCheckout option in fetchFromGitHub instead, as we have better meta data information on fetchFromGitHub than on fetchurl.

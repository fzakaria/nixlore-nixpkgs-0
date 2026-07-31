From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: set pname and version
Date: Fri, 31 Jul 2026 06:22:02 +0000
Message-ID: <541953.c5139967299@nixpkgs.nixlore.dev>
In-Reply-To: <541953@nixpkgs.nixlore.dev>
References: <541953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541953#issuecomment-5139967299
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `nixosTests.containers-ip` (which would block all channels with nixos tests)

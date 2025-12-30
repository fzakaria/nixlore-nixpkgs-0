From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot-resolver: skip config validation when cross-compiling
Date: Tue, 30 Dec 2025 08:16:46 +0000
Message-ID: <474509.c3698622916@nixpkgs.nixlore.dev>
In-Reply-To: <474509@nixpkgs.nixlore.dev>
References: <474509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474509#issuecomment-3698622916
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the config by a build for a different platform could be feasible in theory, but I'm afraid it won't be 100%, as there are some differences.  For example, darwin doesn't support more than 1 worker.

From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv/linux on powerpc64le
Date: Mon, 23 Mar 2026 15:16:29 +0000
Message-ID: <501737.c4111418917@nixpkgs.nixlore.dev>
In-Reply-To: <501737@nixpkgs.nixlore.dev>
References: <501737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501737#issuecomment-4111418917
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check on one such machine (I have 64-bit POWER, but locked to big-endian) if updating the bootstrap files fully resolves the issue and lets you build `stdenv` again, and submit a refresh PR if it does? The script & instructions on how to do this are in [/maintainers/scripts/bootstrap-files](https://github.com/NixOS/nixpkgs/tree/f9f800ad304bd038a20353562d47455edb837375/maintainers/scripts/bootstrap-files#how-to-request-the-bootstrap-seed-update).

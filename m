From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2-gnutls: 1.22.1 -> 1.23.0
Date: Tue, 02 Jun 2026 09:01:53 +0000
Message-ID: <526396.r4408190349@nixpkgs.nixlore.dev>
In-Reply-To: <526396@nixpkgs.nixlore.dev>
References: <526396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526396#pullrequestreview-4408190349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- applied in https://gitlab.nic.cz/knot/knot-dns/-/commit/5a881202660c5ea7c692b67ee5804b5d05234c4c
- the only problem in `.tests` is flaky `nixosTest.kea`, regardless of this update

Reviewed-by: vcunat <vcunat@users.noreply.github.com>

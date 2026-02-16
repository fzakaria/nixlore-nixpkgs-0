From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.*: fix various build breaks from SBCL 2.6.0
Date: Mon, 16 Feb 2026 20:56:03 +0000
Message-ID: <491068.c3910479082@nixpkgs.nixlore.dev>
In-Reply-To: <491068@nixpkgs.nixlore.dev>
References: <491068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491068#issuecomment-3910479082
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on staging because the overridden attribute does not exist anymore due to 131418601897b01a6081b04acae3b878c341253b.

@7c6f434c your change and your merge.

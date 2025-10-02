From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time: fix build on non-glibc
Date: Thu, 02 Oct 2025 06:19:38 +0000
Message-ID: <447166.c3359322033@nixpkgs.nixlore.dev>
In-Reply-To: <447166@nixpkgs.nixlore.dev>
References: <447166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447166#issuecomment-3359322033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks correct at a glance for the changes brought by gcc upgrades.  Declaring functions with empty parameter list (which implies that it takes a single `int`) is an ugly side of old C.

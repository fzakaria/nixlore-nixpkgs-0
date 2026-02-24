From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/cygwin: add cross bootstrap tools
Date: Tue, 24 Feb 2026 01:34:09 +0000
Message-ID: <475998.c3948362826@nixpkgs.nixlore.dev>
In-Reply-To: <475998@nixpkgs.nixlore.dev>
References: <475998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475998#issuecomment-3948362826
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, this would use something similar to the linux minimal-bootstrap path to bootstrap fully from source without using the `bootstrap-files` mechanism, for reproducibility and auditability reasons. Is there any way to do that with Cygwin?

(Note I'm asking because I only have experience with Linux, where we've already implemented this approach through the previously-mentioned minimal-bootstrap package set, which you can see in `pkgs/os-specific/linux/minimal-bootstrap`)

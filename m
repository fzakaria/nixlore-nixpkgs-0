From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lisp-modules: set lisp attrs in passthru
Date: Fri, 01 Aug 2025 15:18:35 +0000
Message-ID: <429897.c3144932049@nixpkgs.nixlore.dev>
In-Reply-To: <429897@nixpkgs.nixlore.dev>
References: <429897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429897#issuecomment-3144932049
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of design exploration: in principle, one also replace wrapLisp with lispPassthru and just assign it (with `//` if implementation-specific stuff is needed) instead of inheriting?

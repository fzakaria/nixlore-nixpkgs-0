From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 19:14:35 +0000
Message-ID: <593134.c7172019190@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#issuecomment-7172019190
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it’s tzdata that’s failing, you need https://github.com/NixOS/nixpkgs/pull/582577 if building directly on https://github.com/NixOS/nixpkgs/pull/562683.

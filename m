From: "jqslr" <jqslr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: prepend target triple to pkg-config calls when cross
Date: Mon, 16 Nov 2026 07:26:46 +0000
Message-ID: <560025.c6910199797@nixpkgs.nixlore.dev>
In-Reply-To: <560025@nixpkgs.nixlore.dev>
References: <560025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560025#issuecomment-6910199797
X-GitHub-Login: jqslr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the suggested changes by sternenseemann, they fix the builds for pkgsStatic.{s6,exceline}, which are currently broken as well.

From: "aliheidary1381" <aliheidary1381@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantor: fix dependencies
Date: Fri, 04 Sep 2026 12:49:01 +0000
Message-ID: <544033.c5540661947@nixpkgs.nixlore.dev>
In-Reply-To: <544033@nixpkgs.nixlore.dev>
References: <544033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544033#issuecomment-5540661947
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the PCRE2 problem at build time instead of post-build patchelf. This is a better approach.

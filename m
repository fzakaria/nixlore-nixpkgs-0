From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: use -std=c23 when cross compiling with clang
Date: Sat, 21 Feb 2026 14:17:03 +0000
Message-ID: <491436.c3938857682@nixpkgs.nixlore.dev>
In-Reply-To: <491436@nixpkgs.nixlore.dev>
References: <491436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491436#issuecomment-3938857682
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg builds failing, so I'm afraid to say I guess we do need to make this conditional on Clang and use C23.  I thought we'd tested it worked with GCC. :(

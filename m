From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libultrahdr: fix build on i686-linux
Date: Mon, 22 Jun 2026 03:13:35 +0000
Message-ID: <533983.c4764379432@nixpkgs.nixlore.dev>
In-Reply-To: <533983@nixpkgs.nixlore.dev>
References: <533983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533983#issuecomment-4764379432
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before #533168, all x86 builds were reset to i386, which requires `-latomic` to compile.

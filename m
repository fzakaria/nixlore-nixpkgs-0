From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clevercsv: fix build error
Date: Mon, 16 Nov 2026 21:13:32 +0000
Message-ID: <562842.c6929528668@nixpkgs.nixlore.dev>
In-Reply-To: <562842@nixpkgs.nixlore.dev>
References: <562842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562842#issuecomment-6929528668
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can start a new PR in which you revert the commit and set `meta.broken = lib.versionAtLeast chardet.version "6"`.

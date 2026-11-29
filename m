From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] httm: clean up optional scripts
Date: Sun, 29 Nov 2026 18:55:24 +0000
Message-ID: <496091.c7260865951@nixpkgs.nixlore.dev>
In-Reply-To: <496091@nixpkgs.nixlore.dev>
References: <496091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496091#issuecomment-7260865951
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I increased the package priority to 4. `nicotine-plus` already has a bin output `nicotine-plus` symlinked to its `nicotine` binary, which is usable in the situation when both packages are installed.

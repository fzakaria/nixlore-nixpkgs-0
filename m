From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghdl-gcc
Date: Mon, 13 Apr 2026 01:53:10 +0000
Message-ID: <447662.c4233297867@nixpkgs.nixlore.dev>
In-Reply-To: <447662@nixpkgs.nixlore.dev>
References: <447662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447662#issuecomment-4233297867
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my investigation, the error appears to be we use a newer gcc source than ghdl knows what to deal with. Upstream ghdl builds against gcc 13, so changing us to build against that should fix the issues. I'll open a pull request soon with these changes, and also the bump to 6.0.0

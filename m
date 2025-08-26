From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better ways of handling/changing `nix` implementations
Date: Tue, 26 Aug 2025 07:40:34 +0000
Message-ID: <436936.c3222998645@nixpkgs.nixlore.dev>
In-Reply-To: <436936@nixpkgs.nixlore.dev>
References: <436936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436936#issuecomment-3222998645
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think lixPackages is the better approach than trying to overlay packages adhoc and hope for the best. This already has caused bug reports in projects of mine in the past where the CLI was in fact not compatible.

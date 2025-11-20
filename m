From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system-path: files from propagated outputs, like `terminfo`, are superceded by their namesakes from `corePackages`
Date: Thu, 20 Nov 2025 10:51:45 +0000
Message-ID: <461348.c3557279100@nixpkgs.nixlore.dev>
In-Reply-To: <461348@nixpkgs.nixlore.dev>
References: <461348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461348#issuecomment-3557279100
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we lower the priority value for propagations and raise it for `corePackages` (or at least Ncurses)?

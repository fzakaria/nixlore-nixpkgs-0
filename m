From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pitivi: Unable to install using "sudo nixos-rebuild switch"
Date: Thu, 11 Sep 2025 04:02:48 +0000
Message-ID: <441923.c3277333195@nixpkgs.nixlore.dev>
In-Reply-To: <441923@nixpkgs.nixlore.dev>
References: <441923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441923#issuecomment-3277333195
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That just means you're building the package locally and possibly running out of memory (or your drive is failing).

But you also shouldn't be building it locally. The issue is you're running 24.11 and you should've upgraded back in June to 25.05.

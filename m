From: "c6rg0" <c6rg0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatext: 1.202.1 -> 1.230.5
Date: Tue, 09 Dec 2025 15:45:40 +0000
Message-ID: <469272.c3632944481@nixpkgs.nixlore.dev>
In-Reply-To: <469272@nixpkgs.nixlore.dev>
References: <469272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469272#issuecomment-3632944481
X-GitHub-Login: c6rg0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cudatext-gtk won't build, and I can't find a way to fix it. It'll have to send an issue report to the cudatext repo to get help (the problem is well documented, but I need to find a way to translate it to nix). Until then, anyone is free to try and successfully build it using nix-review (nix-build works since it only builds cudatext). I'll close this pr and a new one will be made once a workaround is found.

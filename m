From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: joplin-desktop
Date: Thu, 09 Oct 2025 14:49:32 +0000
Message-ID: <450249.c3386203726@nixpkgs.nixlore.dev>
In-Reply-To: <450249@nixpkgs.nixlore.dev>
References: <450249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450249#issuecomment-3386203726
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried `nix build .#joplin-desktop` on current master (x86_64-linux) and the build succeeds, so I cannot reproduce the failure here. Looks like this might be specific to aarch64-darwin.

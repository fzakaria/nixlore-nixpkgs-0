From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burpsuite: fix wordlists not available in file picker
Date: Thu, 05 Feb 2026 11:37:50 +0000
Message-ID: <486993.c3853064992@nixpkgs.nixlore.dev>
In-Reply-To: <486993@nixpkgs.nixlore.dev>
References: <486993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486993#issuecomment-3853064992
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the best way forward would be to define a default: `wordlistDir ? "/usr/share/wordlists"` and for more complex scenarios like bundling it directly with the wordlists package we can do it in our home-manager module:
https://github.com/Red-Flake/burpsuite-nix

Let me know what you think!

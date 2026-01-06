From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: plasticscm-client-gui
Date: Tue, 06 Jan 2026 16:42:06 +0000
Message-ID: <476860.c3715428505@nixpkgs.nixlore.dev>
In-Reply-To: <476860@nixpkgs.nixlore.dev>
References: <476860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476860#issuecomment-3715428505
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can use `postFetch` in the `src` to strip that metadata, [example](https://github.com/NixOS/nixpkgs/blob/db8f579dd1a5a9eed401d7723283554c43421cac/pkgs/by-name/du/dutree/package.nix#L11-L21).

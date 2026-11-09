From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stash-clipboard
Date: Mon, 09 Nov 2026 14:09:23 +0000
Message-ID: <585487.c6742096993@nixpkgs.nixlore.dev>
In-Reply-To: <585487@nixpkgs.nixlore.dev>
References: <585487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585487#issuecomment-6742096993
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this is because of the changes with the Rust platform in Nixpkgs. @fxzzi if you could take a look it'd be great, there's a bunch of prior art you can use; simply having sqlite in `buildInputs` should be enough if I'm not mistaken.

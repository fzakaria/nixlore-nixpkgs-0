From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp-bin: fails to launch on aarch64-darwin
Date: Tue, 16 Sep 2025 13:01:08 +0000
Message-ID: <443380.c3298663686@nixpkgs.nixlore.dev>
In-Reply-To: <443380@nixpkgs.nixlore.dev>
References: <443380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443380#issuecomment-3298663686
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, you need to use `floorp-bin-unwrapped` - the exact same problem as with `firefox-bin` (see https://github.com/NixOS/nixpkgs/pull/410404), due to code signing.

Not much we can do here unfortunately.

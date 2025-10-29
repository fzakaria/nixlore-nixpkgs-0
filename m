From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Wed, 29 Oct 2025 17:56:59 +0000
Message-ID: <456256.c3462884338@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3462884338
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel fairly comfortable saying that this is an issue in Nix-land and that upstream shouldn't worry about it. We're providing a weird macOS environment that doesn't have dtrace, it's on us to make it work. This patch will work fine, and in the future we should be able to remove it by supporting dtrace.

From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-platform-tools: init at 1.57
Date: Sun, 04 Oct 2026 22:24:53 +0000
Message-ID: <570137.c5985119617@nixpkgs.nixlore.dev>
In-Reply-To: <570137@nixpkgs.nixlore.dev>
References: <570137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570137#issuecomment-5985119617
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we need all of these versions , is that for compatibility reasons that some people might need an older tool chain ?

The usual policy of nixpkgs is to keep a single version unless some other tools need multiple versions to build (see cargo-pgrx for example )

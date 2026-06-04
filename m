From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_26: build V8 as a separate derivation
Date: Thu, 04 Jun 2026 15:48:47 +0000
Message-ID: <527978.c4623807086@nixpkgs.nixlore.dev>
In-Reply-To: <527978@nixpkgs.nixlore.dev>
References: <527978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527978#issuecomment-4623807086
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import-from-derivation (IFD) is not allowed on Hydra. You should include `v8.nix` in nixpkgs if you plan on importing it.

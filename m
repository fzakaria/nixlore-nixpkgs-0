From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rpcbind: declare rpc user unconditionally to break recursion
Date: Sun, 13 Sep 2026 14:47:03 +0000
Message-ID: <540058.c5653978847@nixpkgs.nixlore.dev>
In-Reply-To: <540058@nixpkgs.nixlore.dev>
References: <540058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540058#issuecomment-5653978847
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ughhhhh... I get the change and I get that it is good, but does that mean all the modules that declare users need to be like this, not just rpcbind? Maybe there's a better way...

From: "ChanningHe" <ChanningHe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/komodo-periphery: init module
Date: Sun, 19 Oct 2025 02:52:56 +0000
Message-ID: <453406.c3419163006@nixpkgs.nixlore.dev>
In-Reply-To: <453406@nixpkgs.nixlore.dev>
References: <453406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453406#issuecomment-3419163006
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up about the service naming: this service runs the `periphery` binary from the `komodo` package. I chose `komodo-periphery` as the service name since using just `komodo` or `periphery` seemed unclear. 
Happy to rename if there's a better convention!

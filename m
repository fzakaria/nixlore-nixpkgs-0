From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc-health-probe: init at 0.4.40
Date: Mon, 25 Aug 2025 15:46:03 +0000
Message-ID: <436778.c3220793905@nixpkgs.nixlore.dev>
In-Reply-To: <436778@nixpkgs.nixlore.dev>
References: <436778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436778#issuecomment-3220793905
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc You mean that I should move the function to `thanos.nix`? That's not the only place I want to use it, it's useful for #436466 and everything else that implements a gRPC server.

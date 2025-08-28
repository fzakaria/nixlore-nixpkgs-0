From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda: 12.x -> 13
Date: Thu, 28 Aug 2025 19:40:50 +0000
Message-ID: <437943.c3234725427@nixpkgs.nixlore.dev>
In-Reply-To: <437943@nixpkgs.nixlore.dev>
References: <437943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437943#issuecomment-3234725427
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you'd need to add it to the propagated inputs for `cuda_cudart`.

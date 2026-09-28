From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] speechd: refactor and small improvements
Date: Mon, 28 Sep 2026 14:34:01 +0000
Message-ID: <470797.c5872125517@nixpkgs.nixlore.dev>
In-Reply-To: <470797@nixpkgs.nixlore.dev>
References: <470797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470797#issuecomment-5872125517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I kept forgetting to look at this. It was mostly okay now, I fixed the conflict and just dropped https://github.com/NixOS/nixpkgs/commit/cf73d7350e70b816ae84fa6d2227984ba43dd803 since it was too verbose and `speechd-minimal` is already distinguished by `libsOnly` on search.nixos.org. I also edited the pipewire commit to add `withPipewire = false` to `speechd-minimal`.

From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] saunafs: 5.1.2 -> 5.3.0
Date: Mon, 17 Nov 2025 09:21:45 +0000
Message-ID: <451796.c3540744077@nixpkgs.nixlore.dev>
In-Reply-To: <451796@nixpkgs.nixlore.dev>
References: <451796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451796#issuecomment-3540744077
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the problem on `aarch64-linux` is not connected to this update: https://hydra.nixos.org/build/314014744 (broke already on master in mid September).

I do not have the resources to bisect on  `aarch64-linux` . Needs to be resolved in a seperate PR.

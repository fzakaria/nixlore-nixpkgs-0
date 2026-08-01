From: "kiljacken" <kiljacken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-swap: define cache directories
Date: Sat, 01 Aug 2026 10:28:30 +0000
Message-ID: <545924.c5151025655@nixpkgs.nixlore.dev>
In-Reply-To: <545924@nixpkgs.nixlore.dev>
References: <545924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545924#issuecomment-5151025655
X-GitHub-Login: kiljacken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this broke my config due to now needing mkForce when overriding `systemd.services.llama-swap.environment.LLAMA_CACHE`.

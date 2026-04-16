From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: migrate to by-name, switch to finalAttrs
Date: Thu, 16 Apr 2026 13:55:42 +0000
Message-ID: <481675.c4260615812@nixpkgs.nixlore.dev>
In-Reply-To: <481675@nixpkgs.nixlore.dev>
References: <481675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481675#issuecomment-4260615812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, #510583 should fix this. In the meantime, this means that the example in the [manual migration guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#manual-migration-guidelines) is still problematic, since it still changes the `.override` interface...

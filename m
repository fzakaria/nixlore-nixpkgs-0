From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.49.2 -> 0.50.0
Date: Sat, 07 Nov 2026 20:32:17 +0000
Message-ID: <582788.c6712661074@nixpkgs.nixlore.dev>
In-Reply-To: <582788@nixpkgs.nixlore.dev>
References: <582788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582788#issuecomment-6712661074
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing the failure on zfs. Toastal's patch works for me as well (though I put it in postPatch instead of preCheck), but of course it does, since it just disables the test :P Seems to be a pretty similar situation to https://github.com/NixOS/nixpkgs/pull/565182

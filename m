From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: fix build
Date: Sat, 16 May 2026 19:37:20 +0000
Message-ID: <520925.c4467907373@nixpkgs.nixlore.dev>
In-Reply-To: <520925@nixpkgs.nixlore.dev>
References: <520925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520925#issuecomment-4467907373
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi from the Darmstadt ZHF Event :wave:

I was just looking into this failure as well when i noticed this PR.

I would've just gone with an `rm -f $out/bin/!(ronin*)` and be done with it :sweat_smile:

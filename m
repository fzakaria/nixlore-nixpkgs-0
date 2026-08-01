From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Sat, 01 Aug 2026 15:03:57 +0000
Message-ID: <547493.c5151983546@nixpkgs.nixlore.dev>
In-Reply-To: <547493@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#issuecomment-5151983546
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why it suddenly started building jujutsu, but I can't get past the expected tests which expect English in the program's output :')

I stumbled across the cargoBuildFlags and cargoTestFlags, which can be used to define which specific package to build. Used that to limit it to the kenjutu-nvim target. If there's some other way, please enlighten me.

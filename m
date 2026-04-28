From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caffeine: does not work due to missing permissions
Date: Tue, 28 Apr 2026 22:26:39 +0000
Message-ID: <514418.c4339525573@nixpkgs.nixlore.dev>
In-Reply-To: <514418@nixpkgs.nixlore.dev>
References: <514418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514418#issuecomment-4339525573
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried to select Caffeine in this accessibility menu and click the `-` button to remove it, then click the `+`, browse to the Caffeine app location and add it again?

It works fine for me. macOS permissions behave weirdly with Nix-built apps, I have similar problems with other Nix-built apps, the `-`/`+` fixes it

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gnome2: drop package set
Date: Sat, 01 Aug 2026 02:42:53 +0000
Message-ID: <544888.c5149349727@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888#issuecomment-5149349727
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest dropping `jwm-settings-manager`. I am not using it anymore. According to repology, NixOS is the only distribution packaging it. The last commit on its github repository was on Jul 14, 2018. I do not think many people uses JWM and the JWM settings manager.

i've dropped it accordingly. also removes one of our dependencies on the Bazaar codehosting service at Launchpad, which is going away. thanks!

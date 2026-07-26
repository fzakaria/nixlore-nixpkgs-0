From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Sun, 26 Jul 2026 04:23:59 +0000
Message-ID: <543611.c5082012817@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5082012817
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is expected. Faugus sets UMU_CONTAINER_NSENTER=1, which looks for an already existing Proton namespace for the game to be ran inside it, instead of creating another one.

From what I understand, it allows programs to talk to each other, and it was actually the default behavior, [but it got changed because of a Lutris quirk](https://github.com/Open-Wine-Components/umu-launcher/pull/633).

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 21:08:45 +0000
Message-ID: <530106.rc3391524725@nixpkgs.nixlore.dev>
In-Reply-To: <530106.rc3391339167@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.rc3391339167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391524725
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1700,6 +1700,7 @@ in
>    tiddlywiki = runTest ./tiddlywiki.nix;
>    tigervnc = handleTest ./tigervnc.nix { };
>    tika = runTest ./tika.nix;
> +  timekpr = runTest ./timekpr.nix;

Timepkr is one of the pkexec users and I fixed up the test so I could check if it broke. To that end I hooked it up and made it a container test instead of a heavy vm test.

Tbh, this is the typical low quality I have seen from that maintainer.

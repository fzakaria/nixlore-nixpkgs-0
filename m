From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Wed, 10 Jun 2026 20:34:14 +0000
Message-ID: <530106.rc3391339167@nixpkgs.nixlore.dev>
In-Reply-To: <530106.patch.6ef165d25f17@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev> <530106.patch.6ef165d25f17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#discussion_r3391339167
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1700,6 +1700,7 @@ in
>    tiddlywiki = runTest ./tiddlywiki.nix;
>    tigervnc = handleTest ./tigervnc.nix { };
>    tika = runTest ./tika.nix;
> +  timekpr = runTest ./timekpr.nix;

wait, was this test just not being executed at all before? I don't quite understand what it has to do with pkexec suid removal at least, other than container tests not providing suid support, which was part of the motivation. But this particular test feels somewhat unrelated.

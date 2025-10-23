From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Thu, 23 Oct 2025 19:34:00 +0000
Message-ID: <454884.c3438790040@nixpkgs.nixlore.dev>
In-Reply-To: <454884@nixpkgs.nixlore.dev>
References: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884#issuecomment-3438790040
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean anything in NixOS that uses `nixpkgs.*` will break when using `readOnlyPkgs`. That doesn't sound like a bug.

But since this was incorporated into nixpkgs. I can't have nixpkgs readOnly. It's not like I am using anything from facter, I never configured facter to set anything for my nixpkgs, and I don't know if everyone wants facter to deal with that. At least I think there should be some option to tell it not to touch nixpkgs, rather then resorting to disabling the module, or maybe have the readOnlyPkgs nixosModule disable the facter stuff.

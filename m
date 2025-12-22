From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sunshine: bugs and settings limitations
Date: Mon, 22 Dec 2025 17:51:40 +0000
Message-ID: <433058.c3683165565@nixpkgs.nixlore.dev>
In-Reply-To: <433058@nixpkgs.nixlore.dev>
References: <433058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433058#issuecomment-3683165565
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the help @redbeardymcgee and sorry for the late reply.

Yes `builtins.toJSON` fixed the error I got for the global_prep_command.

Sadly steam doesn't launch for me as well. Tried a bunch of [stuff](https://github.com/NixOS/nixpkgs/issues/217119#issuecomment-2686575930) but nothing worked... Something about `bwrap: Unexpected capabilities but not setuid, old file caps config?`. Idk 

With `settings.file_apps` I just get a conflicting definitions error
```
error: The option `services.sunshine.settings.file_apps' has conflicting definition values:
       - In `/nix/store/cd6v80pj9h7r2prxx9a71y92zq88p1xx-source/nixos/modules/services/networking/sunshine.nix': "/nix/store/b7hymlzhykw4by8awcgl0ywk7myzriz7-apps.json"
       - In `/nix/store/r5rk7j1afdx1ppvkmwlsd97lhf7i9da2-source/hosts/TARS/configuration.nix': "appss.json"
```

So any changes from the WebUI still don't come through.

From: "maikelthedev" <maikelthedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dino Messenger with no default config (sound off) compared to versions elsewhere.
Date: Wed, 10 Dec 2025 14:54:30 +0000
Message-ID: <469614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469614
X-GitHub-Login: maikelthedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using XMPP and found Dino client to be the most adequate to my tastes, but the notification saound cannot be disabled. I talked to one of the developers in Mastodon and discovered Nixos [has exceptionally](https://mastodon.social/@larma/115695818201712635) **sounds on** enabled for everybody in **only Nixos** whereas every other Linux has it by default disabled. 

Can this be fixed (the line below) to have Dino deploy the same that it does everywhere else, with no sounds enabled by default. There's nowhere in the settings to disable that otherwise, there's a file I could delete but it'll come again whenever I "nixos-rebuild switch". 

https://github.com/NixOS/nixpkgs/blob/998d10d2d404fac4ebcf76f472d674a2ff1e697f/pkgs/applications/networking/instant-messengers/dino/default.nix#L93

Alternatively for it to be a Nixos option like this

```nix
dino.enable = true
dino.bell_sound.enable = off
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/469614

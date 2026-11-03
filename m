From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifast: 0.14.2 -> 0.17.1
Date: Tue, 03 Nov 2026 20:07:24 +0000
Message-ID: <581691.rc4459864377@nixpkgs.nixlore.dev>
In-Reply-To: <581691.patch.52dd04313827@nixpkgs.nixlore.dev>
References: <581691@nixpkgs.nixlore.dev> <581691.patch.52dd04313827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581691#discussion_r4459864377
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotifast/package.nix b/pkgs/by-name/sp/spotifast/package.nix

As i suspected the new soloist feature doesn't work without changes.

```suggestion
    pipewire
    libpulseaudio
```

Please add its dependencies so it would work properly.

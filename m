From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Scaling on KDE Wayland is way too large.
Date: Wed, 12 Aug 2026 15:36:11 +0000
Message-ID: <551645.c5268978982@nixpkgs.nixlore.dev>
In-Reply-To: <551645@nixpkgs.nixlore.dev>
References: <551645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551645#issuecomment-5268978982
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I looked into this, and I think Discord is applying both KDE's display scale and its GTK scale, making the UI twice as large

I don't have a KDE machine available to test this properly. Could you fully quit Discord and run:

```console
discord --force-device-scale-factor=1
```

If it fixes the scaling, let me know and I'll open a PR

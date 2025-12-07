From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Sun, 07 Dec 2025 14:22:44 +0000
Message-ID: <468565.c3622209511@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3622209511
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa thanks for testing. Did you set you preferred terminal in the Preferences?

To ensure you have distrobox, you could test as follows:
```
nix-shell -p distrobox
nixpkgs-review pr 468565
./results/distroshelf-x86_64-linux/bin/distroshelf
```

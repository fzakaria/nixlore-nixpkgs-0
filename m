From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 10.0.5 -> 11.0.0
Date: Fri, 10 Apr 2026 12:49:22 +0000
Message-ID: <508132.r4089699331@nixpkgs.nixlore.dev>
In-Reply-To: <508132@nixpkgs.nixlore.dev>
References: <508132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508132#pullrequestreview-4089699331
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changelogs mention "Automatic updates enabled by default", which we probably want to disable in nixpkgs.

https://github.com/PrismLauncher/PrismLauncher/blob/966ecd00bd8a3a252242feb6e3548ebd1878206f/launcher/updater/PrismExternalUpdater.cpp#L64

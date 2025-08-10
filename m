From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] etcd_3_5: 3.5.21 -> 3.5.22
Date: Sun, 10 Aug 2025 20:20:02 +0000
Message-ID: <430176.c3172869378@nixpkgs.nixlore.dev>
In-Reply-To: <430176@nixpkgs.nixlore.dev>
References: <430176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430176#issuecomment-3172869378
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dtomvan Using the nixpkgs darwin community builder I was able to build. Maybe it is an issue with the GitHub Action you are using instead?
>
> GitHub CI here seems good

Hi, back from vacation. The `Pr / Build / *` check doesn't build the package in question. OfBorg does that. (And, well, it hasn't yet for some reason...)

Since you didn't touch any nixos modules or something, in your case, it just builds `nixpkgs/ci/shell.nix`...
https://github.com/user-attachments/assets/8db22df1-27be-463f-a047-9173ddec5b36

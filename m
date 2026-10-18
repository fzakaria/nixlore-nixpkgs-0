From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sun, 18 Oct 2026 15:04:16 +0000
Message-ID: <550395.c6251438066@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#issuecomment-6251438066
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing as there's a few [window managers based on river](https://codeberg.org/river/wiki/src/branch/main/pages/wm-list.md), and all of them have similar startup commands (ie `river -c XXX`), i wonder if defining a shared function for generating modules would be useful?

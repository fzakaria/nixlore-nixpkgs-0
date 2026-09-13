From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Sun, 13 Sep 2026 17:02:04 +0000
Message-ID: <547255.rc4000234110@nixpkgs.nixlore.dev>
In-Reply-To: <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
References: <547255@nixpkgs.nixlore.dev> <547255.patch.d3961a35fa90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255#discussion_r4000234110
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jagex-launcher/update.sh b/pkgs/by-name/ja/jagex-launcher/update.sh

I _think_ it's preferred to use `update-source-version` here instead of a sed. I could be wrong on that. [Here's the openrct2 script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openrct2/update.sh) as an example.

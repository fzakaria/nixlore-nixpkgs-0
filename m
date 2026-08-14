From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add further default settings
Date: Fri, 14 Aug 2026 21:01:46 +0000
Message-ID: <552421.c5298135662@nixpkgs.nixlore.dev>
In-Reply-To: <552421@nixpkgs.nixlore.dev>
References: <552421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552421#issuecomment-5298135662
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log_type change is fine by me, but we should not add any other options for the sake of default values. They may differ between versions supported by the module or change in a future version. There is no point in adding this maintenance burden, because Nextcloud already handles default values itself without the module declaring them explicitly.

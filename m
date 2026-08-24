From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: make package more configurable
Date: Mon, 24 Aug 2026 11:01:57 +0000
Message-ID: <553430.c5394295025@nixpkgs.nixlore.dev>
In-Reply-To: <553430@nixpkgs.nixlore.dev>
References: <553430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553430#issuecomment-5394295025
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, does this mean that `logindSupport` will be `false` on anything but elogind? In that case it should probably be an option like `logindProvider`, matching the existing `logind-provider` Meson option if anything, with `null` or `"none"` or whatever as an option.

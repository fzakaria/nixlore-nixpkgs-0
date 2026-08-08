From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: replace `script`, remove dependency on bash
Date: Sat, 08 Aug 2026 09:38:08 +0000
Message-ID: <550103.r4888573237@nixpkgs.nixlore.dev>
In-Reply-To: <550103@nixpkgs.nixlore.dev>
References: <550103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550103#pullrequestreview-4888573237
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry, but no: you're just degrading the user experience without any real world benefit.
If you really want this, make the shell script conditional on `enableAutoDetection`, so it can be skipped by declaring the interface name.

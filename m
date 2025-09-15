From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add option to pass additional configuration files
Date: Mon, 15 Sep 2025 11:52:34 +0000
Message-ID: <437247.c3291778461@nixpkgs.nixlore.dev>
In-Reply-To: <437247@nixpkgs.nixlore.dev>
References: <437247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437247#issuecomment-3291778461
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably should limit the config parser to array size - 1 additional config files to prevent that from happening

Yes, `if (conf_count > 15) break;` should be enough.

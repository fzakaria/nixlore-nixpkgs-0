From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Fri, 22 Aug 2025 00:58:09 +0000
Message-ID: <430835.c3212601947@nixpkgs.nixlore.dev>
In-Reply-To: <430835@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#issuecomment-3212601947
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, please test if the polkit/dbus rules actually work as intended, otherwise we may as well remove them.

They are used when sing-box is running as an unprivileged user (such as sing-box) and needs to set up resolved-related features.  Since resolved is tested to work, we can be confident that the rules are working.

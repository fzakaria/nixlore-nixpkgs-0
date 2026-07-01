From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop-bin: init at 3.6.2
Date: Wed, 01 Jul 2026 23:17:51 +0000
Message-ID: <514489.c4860795130@nixpkgs.nixlore.dev>
In-Reply-To: <514489@nixpkgs.nixlore.dev>
References: <514489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514489#issuecomment-4860795130
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed support for `x86_64-darwin`, and upstream has stopped shipping the `dmg` as a release asset, instead relying on `desktop.githubusercontent.com` references in the release body (kind-of ironic how github employees somehow don't like their own features enough)... Used `grep` for extracting those URLs from the body, let's see how fast it breaks 😅 (but I can't actually think of anything robust here...)

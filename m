From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: add extraConfigFiles to BindReadOnlyPaths
Date: Wed, 20 May 2026 09:57:57 +0000
Message-ID: <513435.c4497071007@nixpkgs.nixlore.dev>
In-Reply-To: <513435@nixpkgs.nixlore.dev>
References: <513435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513435#issuecomment-4497071007
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not solve the problem that wpa_supplicant can't read private keys when necessary from arbitrary locations as would be necessary for some wpa2 enterprise networks. Not sure what to do there…

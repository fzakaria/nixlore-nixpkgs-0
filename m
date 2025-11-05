From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/facter: add graphics hardware detection
Date: Wed, 05 Nov 2025 23:45:35 +0000
Message-ID: <458177.r3424988668@nixpkgs.nixlore.dev>
In-Reply-To: <458177@nixpkgs.nixlore.dev>
References: <458177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458177#pullrequestreview-3424988668
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything looks good to me, matches upstream and correctly sets the `reportPath != null` guard on all modules.

Only issue is I'm having evaluation failures due to a missing `readOnly` attribute in `nixpkgs.hostPlatform`. Otherwise, LGTM.

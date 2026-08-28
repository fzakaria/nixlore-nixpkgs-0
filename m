From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/portmaster: replace activation script with preStart cleanup
Date: Fri, 28 Aug 2026 12:48:08 +0000
Message-ID: <557329.c5452688466@nixpkgs.nixlore.dev>
In-Reply-To: <557329@nixpkgs.nixlore.dev>
References: <557329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557329#issuecomment-5452688466
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks. Ran the nixos test locally and the switch to unmanaged still restarts the unit and removes the config, marker and api key as expected. Only real change is that cleanup now runs on service start instead of every activation, which is fine since portmaster is the only thing reading those files anyway afaik.

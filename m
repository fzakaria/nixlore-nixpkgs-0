From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:48:54 +0000
Message-ID: <426692.r3052411449@nixpkgs.nixlore.dev>
In-Reply-To: <426692@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#pullrequestreview-3052411449
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this seems good to me; a few more nits and I’d be happy to see this landed.

`settings.Manager` feels weird to me but I can’t come up with any concrete problem it’ll cause to change it down the line. If/when we migrate `systemd.network.config` we’ll need a thing to produce the section structure, so we can adjust this then.

From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openshell update and rework
Date: Wed, 08 Jul 2026 04:29:17 +0000
Message-ID: <538424.c4911379780@nixpkgs.nixlore.dev>
In-Reply-To: <538424@nixpkgs.nixlore.dev>
References: <538424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538424#issuecomment-4911379780
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your work! But to be honest, I'm still inclined to build the packages from source as that's the correct way from package manager's perspectives. I'm not really familiar with either rust or mise but a glimpse at the `mise.toml` and related files in the repo it feels like building gateway, etc is still just a one-liner. Since you mentioned it's hard to build would you like to share some insights?

By the way, I guess at this point we should also supply a systemd unit or something since the gateway is designed to be a system daemon.

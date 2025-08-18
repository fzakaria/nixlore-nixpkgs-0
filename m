From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Mon, 18 Aug 2025 05:56:17 +0000
Message-ID: <426765.c3195227380@nixpkgs.nixlore.dev>
In-Reply-To: <426765@nixpkgs.nixlore.dev>
References: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765#issuecomment-3195227380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s kinda hard to test generically, I think, precisely because of the hardware thing. We could try and get 100% coverage in installer tests but that seems hard to enforce. Or just maintain a manual list of packages the installer can try to use and keep that updated in a best‐effort fashion. Dunno. It feels a little tricky. Maybe @K900 has ideas.

From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No driver found for AMD GPU after recent drop of amdvlk
Date: Tue, 10 Mar 2026 03:05:50 +0000
Message-ID: <498169.c4028296209@nixpkgs.nixlore.dev>
In-Reply-To: <498169@nixpkgs.nixlore.dev>
References: <498169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498169#issuecomment-4028296209
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to disable `hardware.graphics.enable`, rebuild, enable again, rebuild again. When disabling, I also had to disable `programs.steam.enable` because that enables `hardware.graphics` as well. I also noticed that `mesa` was removed when disabled, and added when enabled. So that seems to work.

From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: fails to launch due to `bad option: --disable-gpu-compositing`
Date: Thu, 29 Oct 2026 20:21:06 +0000
Message-ID: <580620.c6507428647@nixpkgs.nixlore.dev>
In-Reply-To: <580620@nixpkgs.nixlore.dev>
References: <580620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580620#issuecomment-6507428647
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to run with `env -u ELECTRON_RUN_AS_NODE heroic` to make it run. I do have `environment.sessionVariables.NIXOS_OZONE_WL = "1";` set, if that's relevant? `NIXOS_OZONE_WL=0 heroic` also fails, though.

To note, I'm on unstable, not 26.05.

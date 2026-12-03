From: "rdk31" <rdk31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.homewhiz: 0.5.27 -> 0.5.30
Date: Thu, 03 Dec 2026 12:53:17 +0000
Message-ID: <597030.c7378990962@nixpkgs.nixlore.dev>
In-Reply-To: <597030@nixpkgs.nixlore.dev>
References: <597030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597030#issuecomment-7378990962
X-GitHub-Login: rdk31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

Two small things:
- Upstream now sets manifest version to 0.0.0 ([PR](https://github.com/home-assistant-HomeWhiz/home-assistant-HomeWhiz/pull/501)), could you apply a postPatch similar to the one used [here](https://github.com/NixOS/nixpkgs/blob/c1cf3bd61bed943220f4dfb1bec44da97f555d9f/pkgs/servers/home-assistant/custom-components/spook/package.nix#L28)?
- Upstream [dropped aiohttp from the manifest](https://github.com/home-assistant-HomeWhiz/home-assistant-HomeWhiz/pull/475), so I think we can also remove it from dependencies.

From: "careb0t" <careb0t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Mon, 15 Sep 2025 23:03:35 +0000
Message-ID: <437992.c3294264631@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3294264631
X-GitHub-Login: careb0t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The client should be replaced with the newer https://github.com/Stremio/stremio-linux-shell. It only has beta release tags right now, but it uses CEF instead of the old qt5 web engine.
> 
> I have a wip but working [package here](https://codeberg.org/nuko/walkure/src/commit/36af1fbf5f08e2c20e1c63f51a692daad82ce154/nix/packages/stremio-linux-shell.nix) in my personal config, if that's of use to anybody.

I was able to get your package working. The new UI is a lot better in my opinion and it feels quite a bit snappier and smoother than the old one. However, I'm having issues with installing community addons via the `stremio://` protocol. Normally on the old version, when my browser detects the `stremio://` protocol and prompts me to open Stremio to install an addon or configure an addon, I get the popup within Stremio asking if I want to install or configure the addon. Now, its like the new Stremio client doesn't recognize the `stremio://` protocol at all. I also cannot install new addons from the addons section of the new Stremio client. Clicking install on any addon doesn't open any new tab or window of my browser.

I am lucky that the new client remembered the old settings and addons I was using with the old client, because if it didn't, I don't think I would be able to install, configure, or use any addons at all. Are you having this issue at all, or does installing/configuring addons work like normal on the old client for you?

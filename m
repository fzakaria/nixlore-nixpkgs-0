From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-artwork.wallpapers: render simple-blue and simple-dark-gray at 5120x2880
Date: Tue, 13 Oct 2026 07:23:52 +0000
Message-ID: <573404.c6140497547@nixpkgs.nixlore.dev>
In-Reply-To: <573404@nixpkgs.nixlore.dev>
References: <573404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573404#issuecomment-6140497547
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Having a NixOS wallpaper available in GNOME is not essential, but it is a really nice touch. Let's see if we can get it in `NixOS/branding`. Makes more sense to maintain it there than here in Nixpkgs.

> Oh also, GNOME can render the SVG as-is. In theory there's no need to convert it to a bitmap, however it's blurry...

I'll try that out! I wonder why it's blurry...

Edit: when I add `width="5120" height="2880"` to the SVG, I can add it as a wallpaper without bluriness. So that's an option as well. Although ideally GNOME would render SVG screenshots at the resolution of the screen, not at some resolution embedded in the SVG.

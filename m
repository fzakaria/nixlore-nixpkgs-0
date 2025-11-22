From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome: Stopped rendering CJK characters
Date: Sat, 22 Nov 2025 21:43:48 +0000
Message-ID: <463615.c3567071571@nixpkgs.nixlore.dev>
In-Reply-To: <463615@nixpkgs.nixlore.dev>
References: <463615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463615#issuecomment-3567071571
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does enabling `fonts.fontconfig.useEmbeddedBitmaps` fix it?

That option unfortunately does not seem to have changed anything. It sounded promising too, RIP

> All font related config I have is
>
>     fonts = {
>       fontDir.enable = true;
>       enableGhostscriptFonts = true;
>       packages = [ <bunch of programming/nerdfont/cjk fonts here> ];
>     };
> Maybe you could also try `fc-cache -rf`, or maybe newer version of chrome https://github.com/nix-community/browser-previews

I have tried the latest browser previews from that repo for stable, beta, and dev and it doesn't fix it unfortunately. I've also tried removing the `fc-cache` and using a temp data directory any time I've tested things.

It's strange I seem to be the only one having this issue when I've never installed any fonts aside from Inter, nor have I defined any `font` field in my configuration previously. I have never had Times New Roman nor Arial installed, so that being the default seems weird. Plus the old version still works for me. If I have to, I will just set that specific version of Chrome to not update.

Do you mind sharing your entire font field from your configuration though? I'd like to test it.

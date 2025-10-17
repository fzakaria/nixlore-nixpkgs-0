From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pro-office-calculator: Display issues, font not loading
Date: Fri, 17 Oct 2025 16:50:34 +0000
Message-ID: <450983.c3416344561@nixpkgs.nixlore.dev>
In-Reply-To: <450983@nixpkgs.nixlore.dev>
References: <450983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450983#issuecomment-3416344561
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iedame if I were to throw a wild guess, the app gets themed when it shouldn't. Because I replicated the issue you have by running `QT_STYLE_OVERRIDE=HighConstrastInverse procalc`; funny enough, the numbers are there, they're just barely visible because they are grey and blend in. This also applies to your screenshot. That said, I also noticed that if I am not focused on the app window (I am running Niri), then it renders properly...

Nevertheless, since you mentioned the Steam version ignores theming (I assuming the game runs 'light' by default?), then it's better to run the game by passing a style override that forces a light theme.

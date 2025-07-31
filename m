From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Thu, 31 Jul 2025 16:01:05 +0000
Message-ID: <429271.c3140510808@nixpkgs.nixlore.dev>
In-Reply-To: <429271@nixpkgs.nixlore.dev>
References: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271#issuecomment-3140510808
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ended up pointing to the upstream flake, for a bit... until that also crashed on login, as well. Then I reverted back to nixos unstable and got past it

For me once I updated hyprland flake input, it started crashing on login. I had to switch to stable version in unstable. It's fine now.

CC @fufexan @vaxry

It crashes as of https://github.com/hyprwm/Hyprland/commit/43966cc787c4a8844ac1e7affaadeedde8f4cc60

I haven't ran a bisect yet.

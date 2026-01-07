From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydub: ffmpeg-full -> ffmpeg
Date: Wed, 07 Jan 2026 01:20:37 +0000
Message-ID: <469076.rc2666763139@nixpkgs.nixlore.dev>
In-Reply-To: <469076.patch.0a4142ba91af@nixpkgs.nixlore.dev>
References: <469076@nixpkgs.nixlore.dev> <469076.patch.0a4142ba91af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469076#discussion_r2666763139
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydub/default.nix b/pkgs/development/python-modules/pydub/default.nix

```suggestion
  ffmpeg-headless,
```

Given that this is a library, any reason we're not going for headless to keep the closure size down?

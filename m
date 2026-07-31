From: "BlueskyFR" <BlueskyFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: fix rpath to match actual libffmpeg.so location
Date: Fri, 31 Jul 2026 01:19:40 +0000
Message-ID: <542467.c5138072376@nixpkgs.nixlore.dev>
In-Reply-To: <542467@nixpkgs.nixlore.dev>
References: <542467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542467#issuecomment-5138072376
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this PR and it does not fix it for me! Still getting the same error.
I installed vivaldi with:
```nix
pkgs.vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
  vivaldi-ffmpeg-codecs = pkgs.vivaldi-ffmpeg-codecs;
  commandLineArgs = ["--ozone-platform-hint=auto"];
}
```

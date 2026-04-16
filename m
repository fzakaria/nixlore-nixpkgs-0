From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: will not launch
Date: Thu, 16 Apr 2026 05:45:52 +0000
Message-ID: <510433.c4257644545@nixpkgs.nixlore.dev>
In-Reply-To: <510433@nixpkgs.nixlore.dev>
References: <510433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510433#issuecomment-4257644545
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Does it start with `--temp-basedir`?

2. Does hardware acceleration works at all? Try running `nix-shell -p mesa-demos --run glxgears`

From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] jellyfin{,-web}: 10.11.7 -> 10.11.8
Date: Thu, 23 Apr 2026 07:59:12 +0000
Message-ID: <507426.c4302659330@nixpkgs.nixlore.dev>
In-Reply-To: <507426@nixpkgs.nixlore.dev>
References: <507426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507426#issuecomment-4302659330
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting.. I just have a small module I use to add intro skip button since a long time https://github.com/skiinganchor/config/blob/main/modules/homelab/services/jellyfin/default.nix

I don't have really a clue then why it shows 10.11.6 to me. 

Actually 10.11.8 was installed!

```sh
nix-store -q --requisites /run/current-system | grep 'jellyfin-web'
/nix/store/kgxbirxjmxxrng28ws2sc7g5vjwfyc58-jellyfin-web-10.11.8
/nix/store/i1krrk7qqclylvr12jawwlr4y9v4p4g2-jellyfin-web-10.11.8
```

I found out the old version was cached in my browser!

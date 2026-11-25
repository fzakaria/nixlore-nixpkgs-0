From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Wed, 25 Nov 2026 00:08:26 +0000
Message-ID: <592721.c7148190110@nixpkgs.nixlore.dev>
In-Reply-To: <592721@nixpkgs.nixlore.dev>
References: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721#issuecomment-7148190110
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goverlay failure is not caused by this PR, it's because I've configured the following in my NixOS config:

```nix
nix = {
  daemonCPUSchedPolicy = "idle";
  daemonIOSchedClass = "idle";
}
```

(I'm assuming the same is true for @Daaboulex with their run of nixpkgs-review?)

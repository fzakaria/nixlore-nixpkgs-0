From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] fish: 4.0.2 -> 4.0.6
Date: Sat, 13 Sep 2025 13:38:01 +0000
Message-ID: <442617.c3288370452@nixpkgs.nixlore.dev>
In-Reply-To: <442617@nixpkgs.nixlore.dev>
References: <442617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442617#issuecomment-3288370452
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's a sandbox issue.

```
error: derivation '/nix/store/g0vxzw8ikzdbz2rpgbj8sxfyyn220cq9-fish-4.0.6.drv' specifies a sandbox profile, but this is only allowed when 'sandbox' is 'relaxed'
```

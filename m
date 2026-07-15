From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Cosmic stable 1.3.0
Date: Wed, 15 Jul 2026 05:21:40 +0000
Message-ID: <542063.c4977137226@nixpkgs.nixlore.dev>
In-Reply-To: <542063@nixpkgs.nixlore.dev>
References: <542063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542063#issuecomment-4977137226
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It checks for XDG_DATA_DIRS, which contains /run/current-system/sw/share, so it should work just fine. The wallpaper not displaying I am not sure, it worked for me last I checked (was in an older version quite sometime ago).

We can probably submit a fix upstream and then apply it using a build feature just like in cosmic-initial-setup

From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: fetch patches from code.ffmpeg.org
Date: Wed, 11 Nov 2026 21:37:42 +0000
Message-ID: <586893.r5865619446@nixpkgs.nixlore.dev>
In-Reply-To: <586893@nixpkgs.nixlore.dev>
References: <586893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586893#pullrequestreview-5865619446
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

seems reasonable in principle. built each patch expression individually before and after, and then diffed them. confirmed that each `hash` field matches, and that the only difference between the patches is the removal of patch headers (the part that can be unstable).

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>

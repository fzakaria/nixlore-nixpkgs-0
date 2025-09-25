From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: limit the amount of build cores
Date: Thu, 25 Sep 2025 15:28:06 +0000
Message-ID: <446056.c3334729098@nixpkgs.nixlore.dev>
In-Reply-To: <446056@nixpkgs.nixlore.dev>
References: <446056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446056#issuecomment-3334729098
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's entirely plausible that Bun isn't (ab)using `@embedFile` nearly as heavily as we are — we use it for animation frames, Unicode lookup tables, etc., all of which are *quite* large. It's probably the same reason why upstream seemingly only took it seriously after Ghostty 1.2 came out, since initially it was stuck in `upcoming` jail for quite a long time during Zig 0.14's development

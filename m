From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 14:19:47 +0000
Message-ID: <474456.r3647680149@nixpkgs.nixlore.dev>
In-Reply-To: <474456@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#pullrequestreview-3647680149
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for picking this up!

I went through the whole diff except glib as I'm out of time now, mostly looks good. Big thanks for splitting up the commits per package, those were easier to review than the `various:` commits. There were a few unrelated changes like `rec` -> `finalAttrs`, `with libs.platforms` removal or removing outdated overrides as suggested previously which is fine, but I think you could keep the scope a little narrower next time.

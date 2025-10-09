From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Thu, 09 Oct 2025 17:11:18 +0000
Message-ID: <447179.c3386793792@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3386793792
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wouldn't super recommend setting the version automatically, since the config format may change between versions.

Are there any downsides specific to this particular case? This theme I'm trying to load is a file packaged within the addon itself, I don't see how it can become incompatible.

I ran a diff with the JSON from the error message and the only thing changed is the version number:
```diff
315c315
<     "minor": 0
---
>     "minor": 1
```

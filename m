From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Wed, 03 Dec 2025 15:14:00 +0000
Message-ID: <428369.c3607345792@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3607345792
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think CI just had a moment, seems fine (On a side note tracy 0.13.0 has been released)

yeah a while ago, but since its not protocol-compatible with some rust tooling which relies on 0.12 (like latest version of the bevy engine) it's probably a bad idea to update in-place
we should probably create a separate package for couple of latest releases

From: "MoritzR" <MoritzR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkwarden: 2.13.4 -> 2.13.5
Date: Thu, 29 Jan 2026 20:27:52 +0000
Message-ID: <483764.c3820142215@nixpkgs.nixlore.dev>
In-Reply-To: <483764@nixpkgs.nixlore.dev>
References: <483764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483764#issuecomment-3820142215
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hii, I checked the source fetch for `v2.13.5`. It resolves to different commit from `v2.13.4`, so the `fetchFromGitHub` hash also needs updating.

That's true, but how do I do that?

I only know of this workflow:
1. Update the git hash / tag to pull from
2. Run nix build
3. Nix complains that the hashes don't match    **<-- this doesn't happen**
4. Copy the new hash from the error message into the sha field

I don't know why it does not work like that here.

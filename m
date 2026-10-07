From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: move cuda licenses into it
Date: Wed, 07 Oct 2026 16:27:25 +0000
Message-ID: <571372.c6042181531@nixpkgs.nixlore.dev>
In-Reply-To: <571372@nixpkgs.nixlore.dev>
References: <571372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571372#issuecomment-6042181531
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better in `lib.licenses` than yet another license list, but like @SomeoneSerge already sad it would be better to move them inline again.

> and personally I'd be happy with the allowLicenses-match-shortName approach we discussed at nixcon.
 
Working on that but wanted to move all licenses over to `mkLicense` first (Noticed that there were some license missing key attrs) this and #540727 where the last few still in tree not using it.

Will also probably move them out of `lib.license` into inline again sometime in the future when I finished implementing.

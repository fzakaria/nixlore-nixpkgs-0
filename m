From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.licenses: improve doc-comments
Date: Fri, 11 Sep 2026 15:08:14 +0000
Message-ID: <562286.r5180232688@nixpkgs.nixlore.dev>
In-Reply-To: <562286@nixpkgs.nixlore.dev>
References: <562286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562286#pullrequestreview-5180232688
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me.

I noticed a bit of inconsistent wording but that might be more of a preexisting issue with the docs of this file for example

`License to which the exception applies` 
vs
`checks for each license included in the license expression`

What is the difference between a license and a license expression? If there is none, can we choose to stick to the simpler grammar? (just `License` )

Personally I want to invert the order of Inputs > Example -> Example > Inputs > Type
because that's more useful for readers. But Like this it is consistent with the current conventions

Reviewed-by: hsjobeki <hsjobeki@users.noreply.github.com>

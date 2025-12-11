From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 16:35:45 +0000
Message-ID: <453904.c3642772453@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#issuecomment-3642772453
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Eveeifyeve Whats the background on the thumbs down, on the CI run comment
> 
> I was trying if the CI would build the authors tests. Is this something i should not have done?

It's advised not to run the command normally in prs the only command you would use ofborg for is nixosTests as stated in README. The tests should run with ofborg automatically unless your doing `nixosTests`. But that is in the nixos folder so I am quite confused if that applys to `/pkgs`?


EDIT: Update to my comment in ofborg readme if you follow the commit style it [should automatically build](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building) but in this case @aMOPel didn't use the commit styling which kinda refers to my block.

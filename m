From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 29 Oct 2026 14:44:57 +0000
Message-ID: <547171.c6499831553@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-6499831553
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau Re: sharing

Can you elaborate a bit more on "Whenever you change something that is shared there are potential side effects on other files of other machines that you cannot see or plan without evaluating all of them."?

It is true that changing something in a "shared" secret's declaration can lead to the configurations of other machines potentially changing as well. Nonetheless, such a change is meaningless unless the new versions of the other configurations are also to be deployed. But deploying said configurations would require evaluating them anyway, so I'm not sure where the issue lies... Is the issue that there's no way to do it incrementally?

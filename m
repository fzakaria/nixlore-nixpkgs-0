From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: patch out Werror
Date: Sat, 18 Oct 2025 18:09:51 +0000
Message-ID: <451301.c3418712651@nixpkgs.nixlore.dev>
In-Reply-To: <451301@nixpkgs.nixlore.dev>
References: <451301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451301#issuecomment-3418712651
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Less Werror in projects means less churn on updates and staging runs. 👍🏼
> 
> I've reached out to the nixpkgs core team for a stance on this matter, I'm willing to go in either direction as long as we uniformly document and enforce it.

Any stance regarding this? #451855 have a similar issue. So far only `server-box`, `ente-auth` and the linked PR are using the `-Wno-deprecated-literal-operator` flag. I'm also willing to go in either direction, I completely understand the hesitation in disabling Werror but at same time I understand the advantages of having less churn and build failures on updates.

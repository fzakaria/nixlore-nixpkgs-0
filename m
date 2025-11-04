From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.2.1 -> 8.3.1
Date: Tue, 04 Nov 2025 14:59:21 +0000
Message-ID: <454434.c3486415871@nixpkgs.nixlore.dev>
In-Reply-To: <454434@nixpkgs.nixlore.dev>
References: <454434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454434#issuecomment-3486415871
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Click 8.2.1 broke tests on some packages, reference: [pallets/click#2939](https://github.com/pallets/click/issues/2939)
> 
> 
> 
> Should we add a patch for that to click?

It was fixed upstream but if 8.3.x update will take a while, it might help fix some of those failures. 

One I checked already excluded Click 8.2.1 in latest update so it is failing due to that restriction. 

It will need a patch too if click is not updated.

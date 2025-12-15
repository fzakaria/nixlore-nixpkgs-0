From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ivpn*: 3.14.34 -> 3.15.0
Date: Mon, 15 Dec 2025 03:03:56 +0000
Message-ID: <467943.c3652691717@nixpkgs.nixlore.dev>
In-Reply-To: <467943@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943#issuecomment-3652691717
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The lets were inherited from the previous packaging. Changed it over to use `finalAttrs`
> 
> What changes do you not agree with otherwise? Migrating will allow the merge-bot to work, meaning updates should be faster&easier now. Previously the bot couldn't merge, and also could produce invalid updates if the vendor hashes of `ivpn` and `ivpn-service` both had to be changed at once

It's was just those changes, because it's recommended if your referencing version in multiple places to use either finalAttrs or rec, but finalAttrs allows you to override. 

I will run a nixpkgs review via actions to make sure this work it will automatically approve this pr upon a successful run.

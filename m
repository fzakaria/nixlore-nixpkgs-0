From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-cli: 2.34.1 -> 2.38.2-beta.01
Date: Tue, 04 Aug 2026 10:56:17 +0000
Message-ID: <542758.c5178039672@nixpkgs.nixlore.dev>
In-Reply-To: <542758@nixpkgs.nixlore.dev>
References: <542758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542758#issuecomment-5178039672
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @NickCao and @khaneliman , I hope you're both well.

I noticed a few weeks back that this PR is syncing the main 1password cli with the beta channel which Austin then pulled (thanks for that).

The cli is now quite out of date (current version is 2.38.1), I am more than happy to assist with this one but wanted to double check to see if anyone else had been working on it.

Seems like the problem would be with the `update.sh` script incorrectly pulling the latest beta version due to some change from 1password in how they publish the package. This is purely an assumption without traversing the script yet, happy to go in depth this weekend if no one else is investigating.

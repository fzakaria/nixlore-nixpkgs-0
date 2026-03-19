From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graylog: tracking issue
Date: Thu, 19 Mar 2026 08:25:25 +0000
Message-ID: <499333.c4088561411@nixpkgs.nixlore.dev>
In-Reply-To: <499333@nixpkgs.nixlore.dev>
References: <499333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499333#issuecomment-4088561411
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say keep until `26.11` which will be unstable once 26.11 is released as stable which is sometime may. The geninue policy is remove once it becomes EOL, because of security issues. Please see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package for more info. ~I would look into a meta.problems marking it for removal in 26.05. I am happy to do a pr for this if you want?~ I have made a pr that should warn people if they use 6.1 here: [#501237](https://github.com/NixOS/nixpkgs/pull/501237) and they can mark it as an error, what ever they wish.

should we also warn about the 6.0?  I propose:

- 25.11 (current stable): backport 6.3 with the warnings/aliases
- 26.05: add 7.0 / 6.3 and add the warnings/aliases about the versions earlier then 6.3 (in our case 6.0/6.1)
- 26.11: remove 6.3, add 7.1, add warning about 7.0

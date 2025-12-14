From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ivpn*: 3.14.34 -> 3.15.0
Date: Sun, 14 Dec 2025 21:58:37 +0000
Message-ID: <467943.c3652255461@nixpkgs.nixlore.dev>
In-Reply-To: <467943@nixpkgs.nixlore.dev>
References: <467943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467943#issuecomment-3652255461
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lets were inherited from the previous packaging. Changed it over to use `finalAttrs`

What changes do you not agree with otherwise? Migrating will allow the merge-bot to work, meaning updates should be faster&easier now. Previously the bot couldn't merge, and also could produce invalid updates if the vendor hashes of `ivpn` and `ivpn-service` both had to be changed at once

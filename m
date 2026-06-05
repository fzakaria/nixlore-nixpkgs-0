From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsertrix-crawler: init at 1.12.4
Date: Fri, 05 Jun 2026 21:22:33 +0000
Message-ID: <441904.r4439661478@nixpkgs.nixlore.dev>
In-Reply-To: <441904@nixpkgs.nixlore.dev>
References: <441904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441904#pullrequestreview-4439661478
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nicely done overall few things I flagged but it builds I did notice there is no `passthru.updateScript` it will require manual intervention everytime you have added yourself as the maintainer so that's really your call if you wanted to make life a little easier it would be `passthru.updateScript = nix-update-script { };`

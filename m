From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/{kanboard, roundcube, baikal, grocy, icingaweb2, selfoss, tt-rss}: don't hard-code nginx user in service
Date: Fri, 17 Apr 2026 02:28:37 +0000
Message-ID: <510765.r4125689964@nixpkgs.nixlore.dev>
In-Reply-To: <510765@nixpkgs.nixlore.dev>
References: <510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510765#pullrequestreview-4125689964
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch! With a [quick search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22listen.owner%22%20%3D%20%22nginx%22%3B&type=code), I found that many other modules have similar issues.

Reviewed-by: yzx9 <yzx9@users.noreply.github.com>

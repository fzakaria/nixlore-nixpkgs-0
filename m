From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/{kanboard, roundcube, baikal, grocy, icingaweb2, selfoss, tt-rss}: don't hard-code nginx user in service
Date: Fri, 17 Apr 2026 03:03:29 +0000
Message-ID: <510765.c4264986762@nixpkgs.nixlore.dev>
In-Reply-To: <510765@nixpkgs.nixlore.dev>
References: <510765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510765#issuecomment-4264986762
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging them into a single PR is encouraged, as it makes the review process easier. You can include separate commits for each service, and update the title to something like `nixos/{baikal, grocy, kanboard}: don't hard-code nginx user in service`. If there are too many services, a more general title such as `various: don't hard-code nginx user in service would` also work.

From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ng-log: init at 0.8.2; glog: move to glog_0_7; deprecate glog
Date: Sat, 20 Sep 2025 14:33:54 +0000
Message-ID: <443790.c3315006426@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790#issuecomment-3315006426
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing per a discussion in the staging matrix room, and because ng-log despite their promises does not maintain a stable API that is fully compatible with glog's API. Therefore it would be a lot of work to migrate, and that would only increase in-tree complexity.

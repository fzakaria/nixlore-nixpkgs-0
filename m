From: "highghlow" <highghlow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: now using newly added qt mirrors
Date: Thu, 26 Nov 2026 19:25:51 +0000
Message-ID: <587163.c7201574935@nixpkgs.nixlore.dev>
In-Reply-To: <587163@nixpkgs.nixlore.dev>
References: <587163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587163#issuecomment-7201574935
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: literally none of the things being changed are in `kdePackages`. Should probably just say `treewide` at this point. Also, qtinstaller has no dependents and can be yeeted into the sun.

I just assumed that everybody using QT sources is in kdePackages... I suppose since you it's a nitpick, it doesn't really matter. I'm also allergic to deleting packages, so qtinstaller will remain in this PR (unless somebody else drops it before this is merged)

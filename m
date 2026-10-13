From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-desktopeditors: add libGL to FHS env
Date: Tue, 13 Oct 2026 17:26:16 +0000
Message-ID: <573631.r5507434638@nixpkgs.nixlore.dev>
In-Reply-To: <573631@nixpkgs.nixlore.dev>
References: <573631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573631#pullrequestreview-5507434638
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All clear.

I checked if this is done in other packages, and it is:

`bigpemu`, `todesk`, `dropbox` and `davinci-resolve` list libGL in targetPkgs as well.

I don't have a Wayland setup, but combined with the above, a report that it fixes it in Wayland is enough for me.

Reviewed-by: nh2 <nh2@users.noreply.github.com>

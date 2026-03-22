From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Sun, 22 Mar 2026 04:12:16 +0000
Message-ID: <501176.c4105416210@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4105416210
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. I did what I think makes sense and it should work fine, like you would add quake-shareware to your systemPackages and symlink it into your ~/.quakespasm/id1/, and then have the ports take in quake-shareware.id1. If you want to *also* change the source ports in this PR then I will need guidance with how best to wrap them so that they don't have to be compiled on the host.

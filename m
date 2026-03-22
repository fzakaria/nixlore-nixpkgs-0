From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sun, 22 Mar 2026 13:03:13 +0000
Message-ID: <501400.c4106227262@nixpkgs.nixlore.dev>
In-Reply-To: <501400@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#issuecomment-4106227262
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assuming wpewebkit is actually useful then wpewebkit is security critical as well. I just found that ubuntu [blacklisted](https://bugs.launchpad.net/ubuntu/+source/wpewebkit/+bug/1981592) this package from debian sync for this reason. I guess if this package is accepted in theory it should be kept up-to-date no matter we are sharing `common.nix` or not :shaking_face:

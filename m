From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslicer: fix startup on X11
Date: Wed, 24 Dec 2025 05:04:35 +0000
Message-ID: <473732.r3609935413@nixpkgs.nixlore.dev>
In-Reply-To: <473732@nixpkgs.nixlore.dev>
References: <473732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473732#pullrequestreview-3609935413
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

thanks! the existing set was mostly trial-and-error until i found what worked on wayland. the different egui-based nix packages all do things slightly differently. it would be nice if we could factor this out somehow and make packaging egui applications less error prone generally. not sure how to do that though.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>

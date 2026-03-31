From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.2.630 -> 4.2.653
Date: Tue, 31 Mar 2026 22:54:58 +0000
Message-ID: <501296.rc3018869309@nixpkgs.nixlore.dev>
In-Reply-To: <501296.rc3018839494@nixpkgs.nixlore.dev>
References: <501296@nixpkgs.nixlore.dev> <501296.rc3018839494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501296#discussion_r3018869309
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix

Decided to make it *.css in case there are any more file structure changes. As an aside, this `sed` always has the risk of breaking with upstream changes since it assumes the 2nd element is the update element.

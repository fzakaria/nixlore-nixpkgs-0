From: "different-name" <different-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 10:02:27 +0000
Message-ID: <485123.c3870694976@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870694976
X-GitHub-Login: different-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.uwsm.waylandCompositors` is a wrapper for `programs.displayManager.sessionPackages`, so that is also broken by https://github.com/NixOS/nixpkgs/pull/484015

I don't think this should have been merged when the UWSM module directly depends on the displayManager module

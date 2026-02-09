From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Mon, 09 Feb 2026 10:05:29 +0000
Message-ID: <485123.c3870710198@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3870710198
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was merged because otherwise people with uwsm did not have a tty1 at all, because of other adjacent legacy unfucking. Also, `programs.uwsm.waylandCompositors` can just be pointed to proxy to `environment.systemPackages` instead, and things will work.

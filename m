From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 16:04:04 +0000
Message-ID: <453173.c3418614137@nixpkgs.nixlore.dev>
In-Reply-To: <453173@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#issuecomment-3418614137
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz I was going through the raw logs for any errors and I found this:
```
wesnoth-devel> Error creating directory "//var/run/wesnothd".
wesnoth> Error creating directory "//var/run/wesnothd".
```
So if I am not mistaken, we also need to change those to `/var/cache/wesnothd${suffix}` for both? I never used the wesnothd but it seems to fail on linux in the current version as well.

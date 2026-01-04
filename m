From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: homebridge-config-ui-x
Date: Sun, 04 Jan 2026 02:05:21 +0000
Message-ID: <476761.c3707531337@nixpkgs.nixlore.dev>
In-Reply-To: <476761@nixpkgs.nixlore.dev>
References: <476761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476761#issuecomment-3707531337
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fmoda3 similar issue here was (temporarily) resolved by pinning `buildNpmPackage` to `nodejs_22`: https://github.com/NixOS/nixpkgs/pull/476179 . Might also work here.

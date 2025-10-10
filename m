From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: add darwin support
Date: Fri, 10 Oct 2025 10:27:01 +0000
Message-ID: <450538.rc2419288507@nixpkgs.nixlore.dev>
In-Reply-To: <450538.rc2418630224@nixpkgs.nixlore.dev>
References: <450538@nixpkgs.nixlore.dev> <450538.rc2418630224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450538#discussion_r2419288507
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fp/fpattern/package.nix b/pkgs/by-name/fp/fpattern/package.nix

I was wondering about that... Less than 2 months ago I didn't know Nix existed so I'm still processing a lot of information.
So the better practice here probably would be to just declare as fetch right? This is only used for those two ports in Nixpkgs indeed.

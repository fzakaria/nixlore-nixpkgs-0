From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.20.8 -> 0.21.1
Date: Mon, 23 Mar 2026 10:40:11 +0000
Message-ID: <499348.c4109635012@nixpkgs.nixlore.dev>
In-Reply-To: <499348@nixpkgs.nixlore.dev>
References: <499348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499348#issuecomment-4109635012
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> New build tag minicore_disabled?

As I can see - `minicore_disabled` is used only for [static builds](https://github.com/xo/usql/blob/0775ee420350bd604f02724f69dbb462c12c041e/build.sh#L127). Which is not the case here

~However, there are some tags that are used based on different architecture of a target system. And the branch is outdated~

UPD: there is no need in conditional build tags. The version update for this package is enough

From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlykey-cli: 1.2.10 -> 1.3.1; onlykey-agent: 1.1.15 -> 1.1.17; python3Packages.kyber-py: init at 1.2
Date: Wed, 02 Dec 2026 05:11:35 +0000
Message-ID: <596415.c7335677119@nixpkgs.nixlore.dev>
In-Reply-To: <596415@nixpkgs.nixlore.dev>
References: <596415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596415#issuecomment-7335677119
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also working on this over at https://github.com/DrymarchonShaun/nixpkgs/tree/onlykey-updates, we mostly have the same changes, but I took the opportunity to package the python library that onlykey-cli is built on separately and change the onlykey-cli package to be based off it instead (using `toPythonApplication`). Since you already created this draft, what do you think about adding those changes here, or should I create a follow-up PR based off this one for those changes?

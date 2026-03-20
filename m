From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-web: 5.0.1 -> 5.0.2
Date: Fri, 20 Mar 2026 22:39:33 +0000
Message-ID: <501458.c4101307087@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458#issuecomment-4101307087
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you get at the full traceback @NickCao and post it in [devpi/devpi#1114 (comment)](https://github.com/devpi/devpi/issues/1114#issuecomment-4096663965) so that the devpi-people can hopefully fix the test? I don't have a way to build on mac.

You could find the full log at https://github.com/NickCao/nixpkgs-review-gha/actions/runs/23323044660

> I have no problem to disabling just the one failing, newly added, test in that changeset out of the 190 or so that succeed, tbh, but I'd feel better about it, if someone could config this builds and works on mac.

I don't have a mac either, this may be nixpkgs specifc, try setting `__darwinAllowLocalNetworking = true;` which may or may not help.

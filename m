From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.devpi-web: 5.0.1 -> 5.0.2
Date: Fri, 20 Mar 2026 09:01:05 +0000
Message-ID: <501458.c4096694703@nixpkgs.nixlore.dev>
In-Reply-To: <501458@nixpkgs.nixlore.dev>
References: <501458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501458#issuecomment-4096694703
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you get at the full traceback @NickCao and post it in https://github.com/devpi/devpi/issues/1114#issuecomment-4096663965 so that the devpi-people can hopefully fix the test? I don't have a way to build on mac.

I have no problem to disabling just the one failing, newly added, test in that changeset out of the 190 or so that succeed, tbh, but I'd feel better about it, if someone could config this builds and works on mac.

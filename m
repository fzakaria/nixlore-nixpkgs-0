From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/systemd-xdg-autostart: init
Date: Tue, 16 Jun 2026 23:01:04 +0000
Message-ID: <522341.c4724327958@nixpkgs.nixlore.dev>
In-Reply-To: <522341@nixpkgs.nixlore.dev>
References: <522341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522341#issuecomment-4724327958
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now adds 4 tests in total `basic`, `disabled`, `in-system-environment`, `in-user-environment`. The only tests added to `passthru.tests` are `basic` and `in-system-environment` because, in my opinion, they are the two most important tests.

The tests were also reworked so they don't depend on timeouts to determine if a test is successful or not.

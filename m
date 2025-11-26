From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchtorrent: don't run these tests on Hydra
Date: Wed, 26 Nov 2025 10:03:35 +0000
Message-ID: <464999.c3580554651@nixpkgs.nixlore.dev>
In-Reply-To: <464999@nixpkgs.nixlore.dev>
References: <464999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464999#issuecomment-3580554651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like these tests were previously failing, and because Hydra wasn't running the tests because the output was unfree, nobody noticed for some time.

This timing out [has been happening](https://hydra.nixos.org/job/nixpkgs/trunk/tests.fetchtorrent.http-link-rqbit.aarch64-darwin/all) since August, eating resources all the time.  And noone's still noticed.

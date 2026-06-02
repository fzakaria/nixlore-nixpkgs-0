From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-compontents.mypyllant: disable failing tests
Date: Tue, 02 Jun 2026 14:18:40 +0000
Message-ID: <527144.c4603323067@nixpkgs.nixlore.dev>
In-Reply-To: <527144@nixpkgs.nixlore.dev>
References: <527144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527144#issuecomment-4603323067
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the story is a bit more complicated. The `python3.pkgs.mypyllant` dependency has gone out of sync as well and causes even more tests to fail. I'll close this and wait until upstream upgrades the `mypyllant` dependency to `0.9.12` as well.

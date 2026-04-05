From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: avoid crashing when fds are closed during switch by using `systemd-run --wait --verbose` instead of `systemd-run --pipe`
Date: Sun, 05 Apr 2026 19:48:01 +0000
Message-ID: <506897.c4189425715@nixpkgs.nixlore.dev>
In-Reply-To: <506897@nixpkgs.nixlore.dev>
References: <506897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506897#issuecomment-4189425715
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As @ElvishJerricco mentioned this might actually be an advantage, making it clearer that this is (also) journal logging - @thiagokokada wdyt?

No, definitely not. This is for sure going to break someone workflow.

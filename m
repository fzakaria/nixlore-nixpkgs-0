From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sun, 11 Jan 2026 18:19:49 +0000
Message-ID: <479036.c3735267975@nixpkgs.nixlore.dev>
In-Reply-To: <479036@nixpkgs.nixlore.dev>
References: <479036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479036#issuecomment-3735267975
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hydra failure has already been fixed and will pass on the next run. The local failure might be because of insufficient RAM to build Zed (I've seen it fail on 32gb machines without swap before, but 64gb is fine).

I'll leave this issue open until nixos-25.11 has advanced to the [fixed commit](https://github.com/NixOS/nixpkgs/commit/22f0c5aaa16b71e32ef891c833afd71f2ef18eea).

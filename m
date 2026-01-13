From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix `rec-set-dynamic-attrs`
Date: Tue, 13 Jan 2026 15:49:33 +0000
Message-ID: <479126.c3745081721@nixpkgs.nixlore.dev>
In-Reply-To: <479126@nixpkgs.nixlore.dev>
References: <479126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479126#issuecomment-3745081721
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already have parser tests https://github.com/NixOS/nixpkgs/blob/master/ci/parse.nix, so this will automatically apply when the changes are released in Lix. We may want to modify the check so that it also triggers on deprecation warnings and not only parse errors, but that should be fairly straightforward to do

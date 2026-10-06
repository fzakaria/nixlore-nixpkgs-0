From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbrr: init at 0.4.0
Date: Tue, 06 Oct 2026 18:02:58 +0000
Message-ID: <557438.r5432646101@nixpkgs.nixlore.dev>
In-Reply-To: <557438@nixpkgs.nixlore.dev>
References: <557438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557438#pullrequestreview-5432646101
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`__darwinAllowLocalNetworking` should be turned on. It is likely passing for you locally because darwin defaults to turning the sandbox off, but `TestRunServePersistListenBindFailureDoesNotWriteWebConfig` fails even with just a [relaxed sandbox](https://github.com/connor-grady/nixpkgs-review-gha/actions/runs/37506295797).

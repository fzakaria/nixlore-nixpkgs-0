From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] requireFile: use stdenvNoCC
Date: Tue, 02 Jun 2026 09:23:49 +0000
Message-ID: <526409.rc3340091714@nixpkgs.nixlore.dev>
In-Reply-To: <526409@nixpkgs.nixlore.dev>
References: <526409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526409#discussion_r3340091714
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix

Sorry, I didn't realize that `requiredFile` is a trivial build helper.
We need to move this to `tests.trivial-builders`.

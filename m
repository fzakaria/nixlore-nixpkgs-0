From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-test-html-report: init at 0.1.3
Date: Mon, 03 Nov 2025 16:19:47 +0000
Message-ID: <446710.c3481374718@nixpkgs.nixlore.dev>
In-Reply-To: <446710@nixpkgs.nixlore.dev>
References: <446710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446710#issuecomment-3481374718
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `package.nix` looks good, but with 0 stars and no apparent users this is probably way too niche to be included in nixpkgs. I am closing this for now, but feel free to reopen if you don't agree.

At least for now this is probably better handled by a `flake.nix`/`default.nix` in your repo, you should even be able to reuse most of the code you wrote for this PR.

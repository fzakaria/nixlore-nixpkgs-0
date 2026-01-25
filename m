From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Sun, 25 Jan 2026 01:13:58 +0000
Message-ID: <470088.r3703064825@nixpkgs.nixlore.dev>
In-Reply-To: <470088@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#pullrequestreview-3703064825
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should really use `lib.extendMkDerivation` rather than an ad-hoc `lib.makeOverridable`

From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsmb: init
Date: Tue, 20 Jan 2026 18:32:50 +0000
Message-ID: <440612.r3683712298@nixpkgs.nixlore.dev>
In-Reply-To: <440612@nixpkgs.nixlore.dev>
References: <440612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440612#pullrequestreview-3683712298
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should really use `lib.extendMkDerivation` and not `lib.makeOverridable`

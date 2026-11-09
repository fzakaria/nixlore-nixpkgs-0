From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Mon, 09 Nov 2026 20:02:34 +0000
Message-ID: <580999.c6750077574@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#issuecomment-6750077574
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux: launcher UI + launching a downloaded client nightly works with the FHS wrapper.

Reworked the launcher packaging to match @Superredstone's `buildFHSEnv` approach from https://github.com/Superredstone/nixpkgs/tree/horizon-init (reimplemented here, bumped to launcher@0.2.57 + server nightly 2026-11-08).

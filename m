From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: replace `systemd` with `systemdLibs`
Date: Fri, 21 Nov 2025 18:49:39 +0000
Message-ID: <463765.r3493982526@nixpkgs.nixlore.dev>
In-Reply-To: <463765@nixpkgs.nixlore.dev>
References: <463765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463765#pullrequestreview-3493982526
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

great catch @drupol! `musikcube` only needs `sd-bus.h` so `systemdLibs` is the appropriate package :rocket:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>

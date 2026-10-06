From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use toLower on CPE product field
Date: Tue, 06 Oct 2026 11:36:07 +0000
Message-ID: <567232.c6015398568@nixpkgs.nixlore.dev>
In-Reply-To: <567232@nixpkgs.nixlore.dev>
References: <567232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567232#issuecomment-6015398568
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick question while the stdenv eval experts are around: Moving some of the CPE helpers to another place (like lib) probably isn't feasible because of some eval performance reason, I guess?

Reason I'm asking: Currently there's no way to generate a CPE based on a cpeParts attrset other than actually assigning cpeParts to some derivation and evaluating meta. I occasionally run into the situation that I'd like to generate a CPE for testing purposes independently of check-meta, but using the same cpeParts system.
Is there any way we could structure the functions such that e.g. makeCPE would be accessible outside check-meta?

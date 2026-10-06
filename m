From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use toLower on CPE product field
Date: Tue, 06 Oct 2026 06:33:00 +0000
Message-ID: <567232.c6010770424@nixpkgs.nixlore.dev>
In-Reply-To: <567232@nixpkgs.nixlore.dev>
References: <567232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567232#issuecomment-6010770424
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wdym "global scope"? This is the default as it is assigned everywhere, i can't see anything more global than this. If you mean apply `toLower` unconditionally, i suspect that is a bad idea - CPE does in theory allow capital letters, i want that to be possible if put explicitly into `meta.identifiers.cpeParts.product` (even though not a single CPE hesiod collected actually falls within that category).

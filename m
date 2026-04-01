From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjwt: 1.18.1 -> 3.3.2
Date: Wed, 01 Apr 2026 20:02:19 +0000
Message-ID: <505488.c4172649540@nixpkgs.nixlore.dev>
In-Reply-To: <505488@nixpkgs.nixlore.dev>
References: <505488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505488#issuecomment-4172649540
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest adding `libjwt_1` as a separate version.

I won't add a version without the fix for CVE-2026-33996.
EDIT: Never mind, that only applies to libjwt >= 3.0.0. So yes, I'll add `libjwt_1` when I get around to it.

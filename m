From: "shamil2" <shamil2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 19 Oct 2026 19:41:27 +0000
Message-ID: <569770.c6275731752@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6275731752
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @delafthi, both points make sense.

On the guard: happy to leave it for a follow-up then. If you'd rather have it in this PR, just say the word and I'll switch to `makeWrapper` — it's a small change.

On Home Manager: great, thanks for taking that on. Since your PR will land the v2 schema split, I'll leave the `tui` alias out here rather than carry a shim. Shout if you'd prefer a temporary alias in the meantime.

Checks are all green now (linux + darwin build and eval), so whenever you get a chance for another look.

From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stanza: 1.15.0 -> 1.15.1
Date: Tue, 17 Nov 2026 18:01:28 +0000
Message-ID: <589572.c6956491349@nixpkgs.nixlore.dev>
In-Reply-To: <589572@nixpkgs.nixlore.dev>
References: <589572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589572#issuecomment-6956491349
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fine.

Did a smoke test importing stanza and downloading a model (`python -c 'import stanza; stanza.download("en"); print(stanza.Pipeline("en")("Nix builds stanza.").sentences[0].words[0].lemma)'`). Worked.

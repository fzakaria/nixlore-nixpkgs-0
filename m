From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: build from source and 0.14.2 -> 0.14.3
Date: Sun, 10 May 2026 14:41:53 +0000
Message-ID: <515962.c4415553187@nixpkgs.nixlore.dev>
In-Reply-To: <515962@nixpkgs.nixlore.dev>
References: <515962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515962#issuecomment-4415553187
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@notklea Yeah, I upgraded to latest signal-cli version. Also updated libsignal-cli and deps.json as it was needed by the newer version, the diff is here: https://github.com/NixOS/nixpkgs/compare/99beff81bf229d88f9228e4f8661d9e9c5b566c3..d0ec99fe79f10c0c73ac4948b04ae9b377dfa66a

Built and tested on aarch64-darwin.

@drupol Thanks for the suggestion, I switched to using `gitMinimal`.

Is there anyting more to be done to get this merged?

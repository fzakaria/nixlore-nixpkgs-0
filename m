From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: fix build for structuredAttrs
Date: Sat, 31 Jan 2026 11:26:40 +0000
Message-ID: <485586.r3732318849@nixpkgs.nixlore.dev>
In-Reply-To: <485586@nixpkgs.nixlore.dev>
References: <485586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485586#pullrequestreview-3732318849
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we use `toGNUCommandLine` instead, per [RFC 0166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md#cli-argument-flags)? This looks nigh-unreadable with the line breaks.

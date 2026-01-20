From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: enable `strictflexarrays1` hardening flag by default
Date: Tue, 20 Jan 2026 03:29:18 +0000
Message-ID: <473648.c3770857791@nixpkgs.nixlore.dev>
In-Reply-To: <473648@nixpkgs.nixlore.dev>
References: <473648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473648#issuecomment-3770857791
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this now, about to run nixpkgs-review for the darwin section. Linux section would have to be done with someone with a much powerful machine as my linux is only via the linux-builder which only has 4 cores.

Looking at the changes they seem good, it's more like testing for broken packages. It might be worth seeing what hydra sees on this pr.

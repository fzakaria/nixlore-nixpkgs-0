From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 02:10:53 +0000
Message-ID: <481484.c3766092128@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3766092128
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nemeott are you sure your original config has the effect that you think it has?

I've never thought of systemd config options to be order-dependent like that. If they were, that would not just just be a use case for `extraConfig`, that would call the whole concept of `settingsToSections` into question.

It looks the effect you're looking for - using domain-specific dns servers - is supported via dns-delegate files: https://man7.org/linux/man-pages/man5/systemd.dns-delegate.5.html

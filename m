From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 6.0.8 -> 6.1.1
Date: Fri, 06 Feb 2026 22:59:57 +0000
Message-ID: <448507.c3862954360@nixpkgs.nixlore.dev>
In-Reply-To: <448507@nixpkgs.nixlore.dev>
References: <448507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448507#issuecomment-3862954360
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> really? how does that work?

I've made some progress. The Nixpkgs manual explains how to deal with gem specific configurations. https://nixos.org/manual/nixpkgs/stable/#gem-specific-configurations-and-workarounds.

There are various examples within nixpkgs using package specific configurations. Look for `gemConfig = defaultGemConfig // {`.

From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: normalize "# added" comment
Date: Mon, 27 Oct 2025 23:47:11 +0000
Message-ID: <456324.c3453826458@nixpkgs.nixlore.dev>
In-Reply-To: <456324@nixpkgs.nixlore.dev>
References: <456324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456324#issuecomment-3453826458
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Hi, do you think this is worth it? Should i also look into further normalization (trailing dot, quotes) and should this be documented somewhere?

Wanted to have your input on theses questions after looking at #455735, and made this draft (simple `sed` replacement for now)

From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-desktop: 0.17.0 -> 0.18.0, enable structuredAttrs
Date: Mon, 09 Nov 2026 12:44:49 +0000
Message-ID: <585401.c6740373299@nixpkgs.nixlore.dev>
In-Reply-To: <585401@nixpkgs.nixlore.dev>
References: <585401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585401#issuecomment-6740373299
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer `radicle-desktop` depends on `radicle-node` which is marked as insecure, so you need to allow that explicitly in nixpkgs-review. nrgha does that by default

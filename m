From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: intersect given and available `meta.platforms`
Date: Thu, 11 Dec 2025 13:59:11 +0000
Message-ID: <457308.c3642064300@nixpkgs.nixlore.dev>
In-Reply-To: <457308@nixpkgs.nixlore.dev>
References: <457308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457308#issuecomment-3642064300
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we maybe throw a warning in this case, too?

sounds good, but it'll require changes in all builders for the sake of consistency

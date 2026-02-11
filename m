From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: use yad instead of zenity to reduce closure size
Date: Wed, 11 Feb 2026 15:34:36 +0000
Message-ID: <489428.c3885221272@nixpkgs.nixlore.dev>
In-Reply-To: <489428@nixpkgs.nixlore.dev>
References: <489428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489428#issuecomment-3885221272
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels backwards. We should get rid of gtk3, not make more uses of it. https://github.com/NixOS/nixpkgs/pull/459808 is probably the better approach.

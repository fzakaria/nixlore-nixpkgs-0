From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarf-fortress-unfuck: use cizra fork
Date: Mon, 07 Sep 2026 21:42:52 +0000
Message-ID: <560901.c5575894899@nixpkgs.nixlore.dev>
In-Reply-To: <560901@nixpkgs.nixlore.dev>
References: <560901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560901#issuecomment-5575894899
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed - that tiny fix is enough to get built-in macros to work with ncurses frontend.
Because this way, other OSes than NixOS can also grab the updated version (if they ever notice it, of course).

From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bruno / bruno-cli: unnecessary dev packages pulled
Date: Thu, 14 May 2026 20:39:28 +0000
Message-ID: <514862.c4454549008@nixpkgs.nixlore.dev>
In-Reply-To: <514862@nixpkgs.nixlore.dev>
References: <514862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514862#issuecomment-4454549008
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, this is an upstream issue -- sounds like something to track with Canvas. Unfortunately, Bruno already adds and removes dependency on canvas every release or so (we don't know why, does not seem like it can be a _real_ dependency given that).

That doesn't mean that, assuming it is tracked with Canvas already, we shouldn't try and make the nixpkgs package more lean in the meantime, but it sounds like extra credit to me. I don't have time in the immediate future to tackle that myself.

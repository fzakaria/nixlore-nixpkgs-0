From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gb-backup: unstable-2021-10-27 -> 0-unstable-2026-06-05; lepton: remove
Date: Mon, 29 Jun 2026 21:25:21 +0000
Message-ID: <536806.c4837210286@nixpkgs.nixlore.dev>
In-Reply-To: <536806@nixpkgs.nixlore.dev>
References: <536806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536806#issuecomment-4837210286
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A whole pivot without touching code. What a time to be alive.

It removed gb-backup initially because it was actually needing lepton, but the newer version was not.

And it updated the whole definition to the new conventions.

And now it's monitoring the nixpkgs-review action and will update that comment when it finishes (this is a personal skill and setup + harness feature).

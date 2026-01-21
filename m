From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fixes the onset detection when started from the desktop
Date: Wed, 21 Jan 2026 14:30:45 +0000
Message-ID: <482022.c3778435955@nixpkgs.nixlore.dev>
In-Reply-To: <482022@nixpkgs.nixlore.dev>
References: <482022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482022#issuecomment-3778435955
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I managed to fix this by starting with a fresh `~/.BitwigStudio`. The version in master worked after clearing this. Apologies for noise!

No problem. But it probably works only from the command-line as the desktop file is running the unwrapped version by default. This PR fixes it. @drupol could you merge this?

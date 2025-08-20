From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 141.0.3 -> 142.0; 140.1.0esr -> 140.2.0esr
Date: Wed, 20 Aug 2025 10:07:49 +0000
Message-ID: <435118.c3205338182@nixpkgs.nixlore.dev>
In-Reply-To: <435118@nixpkgs.nixlore.dev>
References: <435118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435118#issuecomment-3205338182
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`firefox-bin` doesn't do this, but `firefox-esr` won't start even after that button.

`firefox` and `firefox-esr` from the current nixpkgs master don't do this crash for me.

Really weird overall, no logs, just `ExceptionHandler::GenerateDump attempting to generate: **`, etc.

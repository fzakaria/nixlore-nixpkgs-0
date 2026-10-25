From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: update for gnome 51
Date: Sun, 25 Oct 2026 23:36:16 +0000
Message-ID: <575552.c6404966037@nixpkgs.nixlore.dev>
In-Reply-To: <575552@nixpkgs.nixlore.dev>
References: <575552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575552#issuecomment-6404966037
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took the liberty to remove the aliases for now because there is no precedent for adding these for automatically packaged extensions and I'd like to make sure the `gnome48Extensions` drop makes [feature freeze](https://github.com/NixOS/nixpkgs/issues/567960). If you believe removing these aliases was a mistake, please let me know.

I'm also going to open a follow-up PR to do another update run that removes the extensions for GNOME 48 from `extensions.json`.

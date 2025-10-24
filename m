From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.10.7 -> 10.11.0
Date: Fri, 24 Oct 2025 16:55:13 +0000
Message-ID: <453777.c3444077172@nixpkgs.nixlore.dev>
In-Reply-To: <453777@nixpkgs.nixlore.dev>
References: <453777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453777#issuecomment-3444077172
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jellyfin release page at least says that the old library will be backed up (as `library.db.old`). If there aren't stable releases of NixOS that users could use to incrementally migrate/upgrade their jellyfin libraries to 10.10.7 and then to 10.11, then there's no way for users to follow the jellyfin incremental migration instructions anyway.

I seem to recall that in the Sonarr 3->4 upgrade (a907d05c506f) similar dire migration warnings were made upstream, and we decided that a release note was sufficient. So I don't know that I'd overthink things here.

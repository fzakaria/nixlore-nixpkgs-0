From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uradvd: 0-unstable-2025-08-16 -> r26-1e64364d
Date: Fri, 19 Sep 2025 23:12:35 +0000
Message-ID: <443901.c3314142045@nixpkgs.nixlore.dev>
In-Reply-To: <443901@nixpkgs.nixlore.dev>
References: <443901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443901#issuecomment-3314142045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been there already, that won't happen.
> The lead developer does not like the idea of duplicating the information...

What an extremely weird take...

> Should I leave it as is, or revert to the previous version?

If you can still ensure an exact release<->commit mapping, then it's fine to set `version = "r19-318ed497";`. Otherwise, let's fall back to the `0-unstable-*` scheme.

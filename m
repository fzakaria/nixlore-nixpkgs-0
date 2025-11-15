From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnomeExtensions: GIRepository fixes
Date: Sat, 15 Nov 2025 17:20:45 +0000
Message-ID: <461784.c3536693266@nixpkgs.nixlore.dev>
In-Reply-To: <461784@nixpkgs.nixlore.dev>
References: <461784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461784#issuecomment-3536693266
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for taking care of this! How did you figure out this is needed? The extensions didn't work without `dup_default()`?

This was prompted by these upstream PRs:

- https://gitlab.gnome.org/GNOME/glib/-/merge_requests/3856 (turning `gi_repository_prepend_search_path` into a method requiring an instance of `GIRepository`)
- https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4630 (introducing `dup_default`)

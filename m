From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ORCA: BUG missing gi.overrides.Atspi in Python runtime causes incorrect navigation in editable text
Date: Fri, 10 Jul 2026 17:23:51 +0000
Message-ID: <540352.c4937827189@nixpkgs.nixlore.dev>
In-Reply-To: <540352@nixpkgs.nixlore.dev>
References: <540352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540352#issuecomment-4937827189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, looks like this was also discovered by @ndarilek who introduced build-time check in https://gitlab.gnome.org/GNOME/orca/-/merge_requests/283. Though `at-spi2-atk` in `buildInputs` will make the check successful while still not being present at runtime.

From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: forgejo
Date: Tue, 14 Apr 2026 13:12:39 +0000
Message-ID: <509878.c4244143572@nixpkgs.nixlore.dev>
In-Reply-To: <509878@nixpkgs.nixlore.dev>
References: <509878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509878#issuecomment-4244143572
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a flaky test that will be fixed in v15. https://codeberg.org/forgejo/forgejo/pulls/11686

I kicked off a rebuild on hydra in the meantime while I test disabling the failing test.

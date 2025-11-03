From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scopehal-apps: build fix
Date: Mon, 03 Nov 2025 22:53:07 +0000
Message-ID: <454171.c3482931227@nixpkgs.nixlore.dev>
In-Reply-To: <454171@nixpkgs.nixlore.dev>
References: <454171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454171#issuecomment-3482931227
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 that has already been fixed in https://github.com/NixOS/nixpkgs/pull/454166 (mentioned in the description). If you were building it in this branch, then it failed because it wasn't rebased on those changes, but `nixpkgs-review` would already give you the correct build result (the same one I have posted).

I will rebase this branch now so that building within the branch will also work.

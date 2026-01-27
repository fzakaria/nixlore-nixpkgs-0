From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at v20260624.223603
Date: Tue, 27 Jan 2026 06:42:42 +0000
Message-ID: <483788.r3709376529@nixpkgs.nixlore.dev>
In-Reply-To: <483788@nixpkgs.nixlore.dev>
References: <483788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483788#pullrequestreview-3709376529
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead please use the builtin `fetchFromGitHub` fetchSubmodules instead of a big large script with a huge nix fix as it will de-depulicate the codebase. If it is a reason not use it due a problem with the fetcher, It might be worth talking about it in the matrix.

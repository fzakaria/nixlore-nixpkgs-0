From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisparr_3: init at 3.6.2-release.1727
Date: Mon, 21 Sep 2026 11:48:48 +0000
Message-ID: <541612.c5759998306@nixpkgs.nixlore.dev>
In-Reply-To: <541612@nixpkgs.nixlore.dev>
References: <541612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541612#issuecomment-5759998306
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you thought about using `whisparr_2` and `whisparr_3` as the package names, with `whisparr = whisparr_2`?  to me that would be more consistent with other things where multiple versions are packaged, and would give a clear path to defaulting it to _3 in the future.

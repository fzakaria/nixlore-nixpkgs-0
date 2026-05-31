From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sage
Date: Sun, 31 May 2026 16:50:40 +0000
Message-ID: <525085.c4587401471@nixpkgs.nixlore.dev>
In-Reply-To: <525085@nixpkgs.nixlore.dev>
References: <525085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525085#issuecomment-4587401471
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can look at the main PR to find a link to the backport PR. Once you have that, you can check a site such as nixpk.gs to see whether the corresponding channel already advanced. For example, in this case, #524260 is the main PR and #524477 is the backport PR; https://nixpk.gs/pr-tracker.html?pr=524260 shows that the fix has yet to reach `nixos-unstable` (since the fix has been committed to `master`, this will happen eventually), but https://nixpk.gs/pr-tracker.html?pr=524477 shows that it already reached `release-26.05`. You can use https://status.nixos.org to check the progress of the current builds. `nixos-unstable` advances when all builds from an evaluation finish, as long as the `tested` build (which includes all release tests as dependencies) succeeds.

Not sure the above answers your question, feel free to follow up if it doesn't.

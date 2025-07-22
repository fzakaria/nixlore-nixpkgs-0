From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 20:50:37 +0000
Message-ID: <427437.c3104791642@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3104791642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on https://github.com/NixOS/nixpkgs/pull/427460, but dropped the tooling related changes and only took the actual formatting commits. This gives the "run nixfmt 1.0.0" the right base, as it operates on *already formatted code* (thus is a pure "reformat with newer version" and not "format in the first place").

I left the tooling behind, so that both PRs can move independently, whichever blockers are resolved first.

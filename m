From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhttpd: init at 0-unstable-2025-12-24
Date: Tue, 24 Feb 2026 17:34:22 +0000
Message-ID: <442270.c3953667668@nixpkgs.nixlore.dev>
In-Reply-To: <442270@nixpkgs.nixlore.dev>
References: <442270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442270#issuecomment-3953667668
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you'll need to update to the latest uhttpd (2025-12-24), otherwise this fails to build when rebased onto master because of the [cmake 4 update](https://github.com/NixOS/nixpkgs/issues/445447). otherwise LGTM.

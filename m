From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/merge: improve merge operation and error messages
Date: Tue, 04 Nov 2025 15:33:44 +0000
Message-ID: <458412.c3486612719@nixpkgs.nixlore.dev>
In-Reply-To: <458412@nixpkgs.nixlore.dev>
References: <458412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458412#issuecomment-3486612719
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm confused why CI fails on this one. This works perfectly well for me locally.

Ah, of course, there is a code-path that is only taken in the Test workflow. Should be fixed now.

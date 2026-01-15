From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_31: 2.31.2 -> 2.31.3
Date: Thu, 15 Jan 2026 21:50:42 +0000
Message-ID: <478158.c3757046095@nixpkgs.nixlore.dev>
In-Reply-To: <478158@nixpkgs.nixlore.dev>
References: <478158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478158#issuecomment-3757046095
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does the release include the offending patch

Only the shebang one, nix-shell would still be flaky (since we can't do much about the rcfile issue)

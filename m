From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: fusermount not found in $PATH
Date: Thu, 26 Nov 2026 08:50:04 +0000
Message-ID: <582550.c7187076690@nixpkgs.nixlore.dev>
In-Reply-To: <582550@nixpkgs.nixlore.dev>
References: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550#issuecomment-7187076690
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So presumably this is not really a Nix problem and the solution should come from upstream for restic to accept `fusermount3` to?

Apparently it's already being worked on: https://github.com/restic/restic/pull/22000

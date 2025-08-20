From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Wed, 20 Aug 2025 17:21:36 +0000
Message-ID: <429972.c3207369401@nixpkgs.nixlore.dev>
In-Reply-To: <429972@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#issuecomment-3207369401
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every build input becomes a propagated build input on static — is that helpful?

So this whole idea of moving scripts to a separate output doesn't work on static because bash will always be propagated because its in the buildInputs?

Is there a way to fix this (i.e. to ensure that bash isn't propagated)?

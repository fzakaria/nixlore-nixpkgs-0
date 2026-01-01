From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes associated with libgallium-25.2.6.so and nvidia cards
Date: Thu, 01 Jan 2026 15:43:07 +0000
Message-ID: <475673.c3703837507@nixpkgs.nixlore.dev>
In-Reply-To: <475673@nixpkgs.nixlore.dev>
References: <475673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475673#issuecomment-3703837507
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you enable either `environment.enableDebugInfo` or set up `nixseparatedebuginfod` and get a stack trace including symbols from the mesa parts?

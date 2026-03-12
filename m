From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Thu, 12 Mar 2026 15:43:43 +0000
Message-ID: <485294.c4047813267@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-4047813267
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even `defaultArgs`?
I could add it for consistency or leave it out because it is currently explicitly defined and doesn't contain anything that needs escaping.

From: "Dreaming-Codes" <Dreaming-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave-origin: init at 1.91.157
Date: Fri, 24 Apr 2026 18:52:44 +0000
Message-ID: <511131.c4315549509@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131#issuecomment-4315549509
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started using Brave Origin a couple of days ago, and so far it’s been great. The only thing I noticed is that it’s missing some features from Brave. For example, it does not seem to include the Tor feature.

Brave Nightly also lets you choose more specifically what to keep, so I opened PR #513143 to add all the brave channels. While working on it, I also unified everything under a shared `make-brave.nix`, which supersedes this PR.

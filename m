From: "jfietz" <jfietz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jackett
Date: Mon, 12 Jan 2026 02:30:15 +0000
Message-ID: <478145.c3736683680@nixpkgs.nixlore.dev>
In-Reply-To: <478145@nixpkgs.nixlore.dev>
References: <478145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478145#issuecomment-3736683680
X-GitHub-Login: jfietz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My system clock is correct, afaict, but hydra also failed: https://hydra.nixos.org/build/318403262/nixlog/2

There were two more version bumps in the last five days, though: https://github.com/NixOS/nixpkgs/commit/da5389a9444517f14a77b02984678df6ba55e1c1
https://github.com/NixOS/nixpkgs/commit/b2ae519feaea4b56211746d5a1bbed07ef9f1293

I assume upstream already "fixed" this again. I'm for your fix and permanently disabling that specific test if they just keep bumping the date by one year...

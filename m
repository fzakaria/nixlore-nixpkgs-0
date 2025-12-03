From: "wlritchi" <wlritchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 12:57:43 +0000
Message-ID: <446714.c3606733131@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3606733131
X-GitHub-Login: wlritchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So did acli and it's plugins work on Mac without buildFHSEnv? If yes, we can create a specific Mac version without buildFHSEnv. If not, do you have an idea, how to get it working on Mac?

Yup, it was working without issue for Jira at least, from [d596fb3](https://github.com/NixOS/nixpkgs/pull/446714/commits/d596fb3fe3915d900e0a2f6d515cc7af6437f78a). Jira seems to work fine from [16745d3](https://github.com/NixOS/nixpkgs/pull/446714/commits/16745d3a32e5aae9ea551edfa71baf1ccd0084a6) as well.

Edit: clarify that I only use the Jira subcommand

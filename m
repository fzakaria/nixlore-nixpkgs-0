From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord-canary: fails to launch with OpenASAR
Date: Thu, 27 Nov 2025 12:19:33 +0000
Message-ID: <465226.c3585571494@nixpkgs.nixlore.dev>
In-Reply-To: <465226@nixpkgs.nixlore.dev>
References: <465226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465226#issuecomment-3585571494
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check if it works with [#465401](https://github.com/NixOS/nixpkgs/pull/465401)?

Can confirm this works for canary `0.0.811`, thank you! If this is helpful, I also noticed that if I fetch both the Discord client and openASAR from the nixpkgs pin in that PR, then the canary version is updated  `0.0.812`, and it will again crash with the same error.

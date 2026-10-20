From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonotic: add Darwin app bundle support
Date: Tue, 20 Oct 2026 14:41:16 +0000
Message-ID: <521771.c6293510180@nixpkgs.nixlore.dev>
In-Reply-To: <521771@nixpkgs.nixlore.dev>
References: <521771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521771#issuecomment-6293510180
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure! As far as I know, the game is setup into two, individually falliable parts. The menu, and the game itself. The menu doesn't load the games assets, so it can appear alright while the game fails. There's also the online capability, which has worked for me, but is harder to test of course if you're not in the community.

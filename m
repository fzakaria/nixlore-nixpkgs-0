From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davis: 5.3.0 -> 5.4.1
Date: Sun, 15 Mar 2026 12:46:41 +0000
Message-ID: <498277.c4062922244@nixpkgs.nixlore.dev>
In-Reply-To: <498277@nixpkgs.nixlore.dev>
References: <498277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498277#issuecomment-4062922244
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the API key, here are the docs for it:
https://github.com/tchapi/davis/blob/main/docs/api/README.md

As far as I understand, we can just pass it via `services.davis.config`. But then it would be visible in the Nix source. Maybe @NickCao was suggesting to add an option similar to `services.davis.appSecretFile`, like `services.davis.apiKeyFile`.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Steam updates at startup, "Could not start dynamically linked executable" when starting game
Date: Sat, 13 Sep 2025 13:00:17 +0000
Message-ID: <442573.c3288327317@nixpkgs.nixlore.dev>
In-Reply-To: <442573@nixpkgs.nixlore.dev>
References: <442573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442573#issuecomment-3288327317
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error is perfectly normal, Steam is running in a special container that creates a conventional filesystem layout, normal NixOS doesn't.

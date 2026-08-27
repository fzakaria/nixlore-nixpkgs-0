From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Thu, 27 Aug 2026 14:40:28 +0000
Message-ID: <556081.c5440753361@nixpkgs.nixlore.dev>
In-Reply-To: <556081@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#issuecomment-5440753361
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @qubitnano for your review.
I agree with everything except for the name of the executable built by the derivation.
sm64ap is indeed a fork of sm64ex, like a mod for the game, so i think the final executable should still be named `sm64ex` (as the program originally does)

The name `sm64ap` comes from the custom shell arguments that the program takes for the link with archipelago (`--sm64ap_name` for example)

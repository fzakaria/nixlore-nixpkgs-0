From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: Starts in the wrong working directory
Date: Thu, 18 Sep 2025 08:31:14 +0000
Message-ID: <442285.c3306197710@nixpkgs.nixlore.dev>
In-Reply-To: <442285@nixpkgs.nixlore.dev>
References: <442285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442285#issuecomment-3306197710
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New hint: it only affects rstudio, and _not_ rstudio-server (the server session starts in the home dir of the user, as it should, I think).

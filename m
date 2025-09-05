From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: factoriolab
Date: Fri, 05 Sep 2025 12:34:20 +0000
Message-ID: <440405.c3258196524@nixpkgs.nixlore.dev>
In-Reply-To: <440405@nixpkgs.nixlore.dev>
References: <440405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440405#issuecomment-3258196524
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm not sure what to do here. The Package just builds the static files needed to host factoriolab. To  "run" it, if you can call it that, you just need to use any webserver( nginx, python http.server, etc.) and point it at the built package.

This just feels like to little to warrant an extra documentation section, or module, but I understand your point, if you're not familiar with either the package, or webservers in general it's not obvious what to do with the package.

Not sure what the typical way here is, how to make it clear how the package is meant to be used.

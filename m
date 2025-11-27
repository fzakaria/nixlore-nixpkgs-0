From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpvScripts.uosc: no fonts on Darwin
Date: Thu, 27 Nov 2025 21:15:09 +0000
Message-ID: <464174.c3587288390@nixpkgs.nixlore.dev>
In-Reply-To: <464174@nixpkgs.nixlore.dev>
References: <464174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464174#issuecomment-3587288390
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we use CoreText on MacOs after all.

I guess the wrapper could prepend `--osd-font-provider=fontconfig` to the comand line when using macOS, but this doesn't feel particularly clean. 

Ideally there is some way to modify the CoreText font search path in the wrapperk

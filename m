From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: enable bitwuzla support
Date: Fri, 27 Feb 2026 13:25:28 +0000
Message-ID: <493005.c3972954269@nixpkgs.nixlore.dev>
In-Reply-To: <493005@nixpkgs.nixlore.dev>
References: <493005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493005#issuecomment-3972954269
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its mostly because of upstream explicitly marked it as "optional dependency" so we shouldnt just bundle everything and throw it at users and say "you must have cvc5 in the closure if you are using smtml"

and its a fairly common practice in nixpkgs: https://github.com/search?q=lang%3ANix+repo%3Anixos%2Fnixpkgs+path%3A%2F%5Epkgs%5C%2F%2F+enable+%3F++false&type=code

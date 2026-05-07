From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tomlua: init at 1.1.5
Date: Thu, 07 May 2026 13:23:09 +0000
Message-ID: <516854.c4397491496@nixpkgs.nixlore.dev>
In-Reply-To: <516854@nixpkgs.nixlore.dev>
References: <516854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516854#issuecomment-4397491496
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you want to submit this in nixpkgs ? what project uses it ? can't you expose it in a flake ?

If you wish to add it to nixpkgs, it's fine to challenge some rules but eventually maintainers have the last word as THEY will have to dedicate their time for free to help with your code. 
Having a single workflow helps the maintainers, if every package does things differently it's a headache. Standardization has more value than closure size or whatever.

Right now we are doing bulk updates because of historical reasons. This might change with the by-name/ workflow but till then please conform to the workflow.

If I may add please work on your communication, there is a pattern of dismissing reviews, mixing 10 different concerns in one issue, spamming 4 messages in 2 minutes. Put yourself in the shoes of a maintainer who works for free and doesn't care about your package, and in my case is also a bit (or a lot depending who you ask) dumb: more than one controversial topic I get lost and close my tab.

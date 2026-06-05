From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] securefs: drop
Date: Fri, 05 Jun 2026 13:40:15 +0000
Message-ID: <528379.c4632115806@nixpkgs.nixlore.dev>
In-Reply-To: <528379@nixpkgs.nixlore.dev>
References: <528379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528379#issuecomment-4632115806
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... is this too niche and if it's a problem the users can create an issue?

that's my opinion here :) I'm open to other opinions though.  

> also, shouldn't the securefs package get removed? (or does this happen in another pr?)

wym? the package was under `/by-name` which means that deleting the file and adding the `throw` in `aliases.nix` is enough AFAIC. Am i missing something?

From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: embedded PDF does not render
Date: Mon, 15 Jun 2026 04:53:55 +0000
Message-ID: <531596.c4704687522@nixpkgs.nixlore.dev>
In-Reply-To: <531596@nixpkgs.nixlore.dev>
References: <531596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531596#issuecomment-4704687522
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried bisecting this using hydrasect but opengl errors proved to be another hoop to jump through. Not sure how to workaround that. Perhaps to script the skipping using `git bisect run`? Might prove useless anyway.

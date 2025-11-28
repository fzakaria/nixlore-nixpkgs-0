From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats: replace remarshal with yj where possible
Date: Fri, 28 Nov 2025 18:34:18 +0000
Message-ID: <464514.c3590107373@nixpkgs.nixlore.dev>
In-Reply-To: <464514@nixpkgs.nixlore.dev>
References: <464514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464514#issuecomment-3590107373
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are using the old remarshal for yaml 1.1. For 1.2 we are using the new one.

Just to clarify, I noted [here](https://github.com/NixOS/nixpkgs/issues/465776#issuecomment-3587531459) that even the older remarshal version we're currently using for yaml 1.1 _can_ produce the desired output, but it requires passing `--yaml-style "|"`, which might remain true of the newer version also.

Not sure what happens if multiple styles are desired for multi-line content in the same document though.

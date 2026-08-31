From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: invalid memory reference
Date: Mon, 31 Aug 2026 12:06:55 +0000
Message-ID: <558243.c5478082801@nixpkgs.nixlore.dev>
In-Reply-To: <558243@nixpkgs.nixlore.dev>
References: <558243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558243#issuecomment-5478082801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. I'm not using the stable branch and this package demands special care in that branch. Here's a fix:

- https://github.com/NixOS/nixpkgs/pull/558368

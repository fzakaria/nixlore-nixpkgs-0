From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hypr{launcher,pwcenter,toolkit,wire}: init at 0.1.0
Date: Mon, 27 Oct 2025 22:21:12 +0000
Message-ID: <453264.c3453551493@nixpkgs.nixlore.dev>
In-Reply-To: <453264@nixpkgs.nixlore.dev>
References: <453264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453264#issuecomment-3453551493
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `hyprtoolkit` got updated to 0.2.0
- `hyprpwcenter` got updated to 0.1.1 and depends on `hyprtoolkit` 0.2.0
- `hyprlauncher` got updated to 0.1.1 and depends on `hyprtoolkit` 0.2.0

hyprlauncher 0.1.1 was broken for me (something like undeclared variable "options").
The other package updates worked for me, but `hyprlauncher` 0.1.0 doesn't work with `hyprtoolkit` 0.2.0 either.

So I won't update these packages for now and would like to keep this pr as is.

Edit:
Sorry for the force-pushes, I was trying to get the tests working again:
`Server Error: Sorry, this diff is taking too long to generate.`

Edit 2:
I removed the mainProgram option from `hyprtoolkit` as it is actually only a library.

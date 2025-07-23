From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbt: wrong jre version + can't override jdk path
Date: Wed, 23 Jul 2025 21:53:50 +0000
Message-ID: <426133.c3110414860@nixpkgs.nixlore.dev>
In-Reply-To: <426133@nixpkgs.nixlore.dev>
References: <426133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426133#issuecomment-3110414860
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently nixpkgs is missing some jre version. Seems to work fine even using `{ jre = pkgs.jdk11; }`

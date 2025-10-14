From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speakeasy-cli: init at 1.636.3
Date: Tue, 14 Oct 2025 06:28:20 +0000
Message-ID: <451628.c3400299407@nixpkgs.nixlore.dev>
In-Reply-To: <451628@nixpkgs.nixlore.dev>
References: <451628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451628#issuecomment-3400299407
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not building this from source?

Unfortunately there is closed parts (not source available) of the source code naming `openapi-generators` private go module which is used to generate sdks. 

So unfortunately we can't build this from source even if we tried. Since that would require a github app/token from speakeasy. 🥹

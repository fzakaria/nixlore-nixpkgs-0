From: "Tyler-Hardin" <Tyler-Hardin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goose-cli: 1.19.1 -> 1.23.2
Date: Sun, 08 Feb 2026 17:27:16 +0000
Message-ID: <488307.c3867682377@nixpkgs.nixlore.dev>
In-Reply-To: <488307@nixpkgs.nixlore.dev>
References: <488307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488307#issuecomment-3867682377
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No rush! One thing, personally, I wouldn't spend much or any time looking into the specific failures. There are a ton because goose devs don't plan for their tests to run in a sandbox, so failures abound. We usually just add --skip flags in checkFlags. I wish we could just disable tests for this package but idrk who to ask if that's ok.

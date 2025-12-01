From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Mon, 01 Dec 2025 19:38:28 +0000
Message-ID: <461756.c3598530275@nixpkgs.nixlore.dev>
In-Reply-To: <461756@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#issuecomment-3598530275
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's a couple of commit names that seem off:

* `nim2: remove 2_0 and 2_2; nim: upgrade to 2.2.6`
* `nimlsp: upgrade to nim; nim: mark broken`

Should be

* `nim: remove 2.x aliases`
* `nimlsp: upgrade to nim 2.2, mark broken`

The 2.2.6 upgrade was moved to a different commit, and the second case made it seem like _nim_ was being marked broken

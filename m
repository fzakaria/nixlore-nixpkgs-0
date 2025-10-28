From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2025.8.4 -> 2025.10.1
Date: Tue, 28 Oct 2025 16:38:12 +0000
Message-ID: <456433.c3457434208@nixpkgs.nixlore.dev>
In-Reply-To: <456433@nixpkgs.nixlore.dev>
References: <456433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456433#issuecomment-3457434208
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also spent some time today to write a proper module and test for authentik. The latter sets up an ldap provider, application and outpost and tests via ldapsearch: https://github.com/NixOS/nixpkgs/pull/456491

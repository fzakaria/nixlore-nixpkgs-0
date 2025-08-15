From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: disable NUMA test-case
Date: Fri, 15 Aug 2025 06:31:59 +0000
Message-ID: <432495.c3190761963@nixpkgs.nixlore.dev>
In-Reply-To: <432495@nixpkgs.nixlore.dev>
References: <432495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432495#issuecomment-3190761963
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh, this should have been either conditional or a silent replace. It doesn't make sense for anything < 18.

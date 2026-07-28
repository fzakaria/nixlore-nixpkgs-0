From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.20.15 -> 3.0.4
Date: Tue, 28 Jul 2026 14:37:58 +0000
Message-ID: <544859.c5105570756@nixpkgs.nixlore.dev>
In-Reply-To: <544859@nixpkgs.nixlore.dev>
References: <544859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544859#issuecomment-5105570756
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or we reuse the existing cache from the tests

The cache from tests could be used as a seed, but new tokenizers could get downloaded during runtime, right? So it has to be a writeable dir

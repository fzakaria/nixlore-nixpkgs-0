From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dawarich: 1.9.2 -> 1.10.1
Date: Fri, 17 Jul 2026 10:11:13 +0000
Message-ID: <542171.c5001936860@nixpkgs.nixlore.dev>
In-Reply-To: <542171@nixpkgs.nixlore.dev>
References: <542171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542171#issuecomment-5001936860
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we change anything about this?

* Regarding BACKGROUND_PROCESSING_CONCURRENCY: Would be equivalent to changing our default for `sidekiqThreads` to 3 if I understand correctly. Then I'd probably pick that change up, yes.
* I think we never set WEB_CONCURRENCY in the NixOS module, right? It appears to be a custom Dawarich environment variable picked up here: https://github.com/Freika/dawarich/blob/ccaf280ed1a7871e4282e3957a9f56bc1764a2dd/config/puma.rb#L34
  In that case I'd probably just leave it as is for now.

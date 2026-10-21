From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.yaml: prevent line folding from corrupting long values
Date: Wed, 21 Oct 2026 11:21:29 +0000
Message-ID: <576748.c6314674439@nixpkgs.nixlore.dev>
In-Reply-To: <576748@nixpkgs.nixlore.dev>
References: <576748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576748#issuecomment-6314674439
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely. But I saw that last ticket closed in the ruamel.yaml tracker was in january. I'm not sure how active that repo is... OTOH I don't think forcing a 80 chars wrapping by default was a deliberate decision here in nixpkgs; probably non wrapping should have been the default behavior in any case since the beginning.

From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options: add `mkEnabledOption`
Date: Tue, 18 Aug 2026 15:22:54 +0000
Message-ID: <553735.c5330309411@nixpkgs.nixlore.dev>
In-Reply-To: <553735@nixpkgs.nixlore.dev>
References: <553735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553735#issuecomment-5330309411
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`default` is the main concern, not `example`.

`example` itself might be forgotten to be merged updated, which is another problem of the `// { … }` workaround but removing `example` wouldn't remove the need the for workaround. another is to make a `mkOption` with 3 commons boilerplate attributes added

`mkBoolOption` and/or the `mkEnableOption'` shorthand fixes this

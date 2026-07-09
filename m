From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Thu, 09 Jul 2026 05:50:13 +0000
Message-ID: <519655.c4921970486@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4921970486
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent idea! I think I was too focused on replicating the `lib.utils.genJqSecretsReplacement` pattern to notice we could do this. I've made the changes, fixed the inline points you made, and tidied up a few other things like the type checking for the `_secret` marker. It's looking much cleaner now overall I think.

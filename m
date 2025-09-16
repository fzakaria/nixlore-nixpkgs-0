From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slskd: add latest configuration options
Date: Tue, 16 Sep 2025 16:49:42 +0000
Message-ID: <443382.c3299582102@nixpkgs.nixlore.dev>
In-Reply-To: <443382@nixpkgs.nixlore.dev>
References: <443382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443382#issuecomment-3299582102
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, and thanks for the PR. Because `services.slskd.settings` is a freeform module, adding new options to the module is not necessary for users to use them. Instead, it's good practice to add the most commonly used options to provide documentation and type checking, while leaving out less common and unnecessary options.

If there are specific, useful options you want to document, I'd be happy to approve adding a more narrow PR. However, this current PR adds options of limited use like `debug` and adds sections without documentation nor individual options (usually, sections themselves do not need to be declared, only their contained options).

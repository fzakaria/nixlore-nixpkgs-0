From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zed-editor: fails to build on Hydra, but does build locally
Date: Wed, 04 Mar 2026 06:37:10 +0000
Message-ID: <496384.c3995617550@nixpkgs.nixlore.dev>
In-Reply-To: <496384@nixpkgs.nixlore.dev>
References: <496384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496384#issuecomment-3995617550
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @niklaskorz,

> Yup this is unrelated to the package. The problem lies with the Hydra Darwin builders.

Thanks for having a look! Do you mind explaining how you came to this conclusion?
(I don't have any idea about our darwin infra but I'm genuinely curious how this is related to a
 `No space left on device (os error 28)` error in a hydra job.)

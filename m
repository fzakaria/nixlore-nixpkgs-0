From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 08:42:53 +0000
Message-ID: <581583.c6599166356@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6599166356
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI I've been maintaining actively for four years with a strong emphasis on Darwin. @pbsds knows me as well.
> 
> To be honest, the 150 packages that appear to be false positives are all "long tail" packages. They may be better off dropped.

I am aware of your contribution history and I've always appreciated it, hence why I was so happy to receive your welcome on the darwin team thread. I just felt unfairly accused of marking packages as broken without any due process or reason, but I would always love to exchange information and of course I will understand if I am wrong in my reasoning.

I will document it later. I've been digging into Hydra and Nixpkgs to find data that can help maintain packages and keep them healthy, including the churn from update bot failures. Because of this, I've also been working on fixing versioning issues like:

- https://github.com/NixOS/nixpkgs/pull/576226
- https://github.com/NixOS/nixpkgs/pull/576936
- https://github.com/NixOS/nixpkgs/pull/576222
- https://github.com/NixOS/nixpkgs/pull/576210

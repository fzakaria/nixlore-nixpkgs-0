From: "er0k" <er0k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-vault: 7.2.0 -> 7.7.5, switch to maintained fork
Date: Thu, 23 Oct 2025 20:14:55 +0000
Message-ID: <454705.c3438960097@nixpkgs.nixlore.dev>
In-Reply-To: <454705@nixpkgs.nixlore.dev>
References: <454705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454705#issuecomment-3438960097
X-GitHub-Login: er0k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems to works if I [disable cgo](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/go.section.md#envcgo_enabled-var-go-cgo_enabled) to statically link the C libs

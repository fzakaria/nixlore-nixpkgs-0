From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: custom remediation messages
Date: Sat, 01 Nov 2025 15:03:05 +0000
Message-ID: <456908.c3476441538@nixpkgs.nixlore.dev>
In-Reply-To: <456908@nixpkgs.nixlore.dev>
References: <456908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456908#issuecomment-3476441538
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LuNeder hi, yes the idea precisely is to have two different instances of Nixpkgs, one CPU-only and one CUDA-only, this way achieving consistency while skipping most of the false-positive rebuilds triggered by early binding. You're probably right that the documentation around this sucks, and in particular that the suggestion about the NixOS option should be removed (I copy-pasted it from the original remediation template)

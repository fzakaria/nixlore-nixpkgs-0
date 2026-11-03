From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swift-certificates: 1.21.0 -> 1.21.1
Date: Tue, 03 Nov 2026 11:51:29 +0000
Message-ID: <582464.c6603060831@nixpkgs.nixlore.dev>
In-Reply-To: <582464@nixpkgs.nixlore.dev>
References: <582464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582464#issuecomment-6603060831
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 4 packages failed to build:
> * age-plugin-se
> * needle
> * protoc-gen-swift
> * sentry-cli

Hmm. Not sure why they failed to build in the action. They all built in my local review. Odd.

Edit: I just noticed `sandbox = true`. These are probably sandboxing issues.

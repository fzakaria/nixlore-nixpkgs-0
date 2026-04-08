From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Wed, 08 Apr 2026 02:35:03 +0000
Message-ID: <498040.c4203423652@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4203423652
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe open a separate PR for amd-aiter

It is in a separate PR, this PR is stacked on top of it: https://github.com/NixOS/nixpkgs/pull/499014

Sorry if this is confusing, I just want this branch to be buildable and up to date, and github doesn't have a better tools for that.

The current PR dependency graph is:
https://github.com/user-attachments/assets/4c582c21-c7bb-4cdc-bf97-f14d586cc04f

https://github.com/NixOS/nixpkgs/pull/499014 - aiter
https://github.com/NixOS/nixpkgs/pull/498056 - kaldi-native-fb
https://github.com/NixOS/nixpkgs/pull/498050 - opentelemetry-api
https://github.com/NixOS/nixpkgs/pull/498051 - opentelemetry-semantic-conventions-ai

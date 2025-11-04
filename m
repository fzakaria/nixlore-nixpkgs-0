From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add allowInsecure parameter
Date: Tue, 04 Nov 2025 23:41:53 +0000
Message-ID: <458283.c3488406543@nixpkgs.nixlore.dev>
In-Reply-To: <458283@nixpkgs.nixlore.dev>
References: <458283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458283#issuecomment-3488406543
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm sympathetic to adding the extraNixpkgsConfig argument, we did. But I really don't want to create a huge interface for this. I see no reason to add this. Instead of excluding packages from evaluation, I want evaluation to go into a different direction: To eval _everything_ - but provide structured output to filter the packages in the result: broken, insecure, unfree, on hydra, etc.

I agree that `ci/eval` will benefit from remaining simple.
Also, I was able to solve my issue without needing this.
Let's close it.

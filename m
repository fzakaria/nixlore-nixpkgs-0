From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-swap: 176 -> 182
Date: Thu, 08 Jan 2026 17:56:12 +0000
Message-ID: <477972.c3725011895@nixpkgs.nixlore.dev>
In-Reply-To: <477972@nixpkgs.nixlore.dev>
References: <477972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477972#issuecomment-3725011895
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into the passthru integration test it passes for the free version. The more extensive unfree version fails because the `model` listed in response object now seems to be the model file name.

`svcqriznxkyq1im2f78v88xjhbr60xhm-smollm2-135m-9e6855bc4be717fca1ef21360a1db4b29d5c559a`
This might be a change in llama.cpp rather than llama-swap

I'll adjust the test & add more useful error messages in a separate PR

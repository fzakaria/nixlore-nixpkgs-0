From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stirling-pdf: Proprietary features and login seem to be enabled
Date: Sun, 10 May 2026 14:17:24 +0000
Message-ID: <515792.c4415502529@nixpkgs.nixlore.dev>
In-Reply-To: <515792@nixpkgs.nixlore.dev>
References: <515792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515792#issuecomment-4415502529
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's very likely that the `-DDISABLE_ADDITIONAL_FEATURES=true` was correct since according to https://www.baeldung.com/gradle-command-line-arguments
> When we want to pass input arguments from the Gradle CLI, we have two choices:
>    setting system properties with the -D flag
>    setting project properties with the -P flag

But the issue still exists, so something is wrong

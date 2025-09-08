From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lovely-injector: fix compilation with rustc 1.89.0
Date: Mon, 08 Sep 2025 18:03:04 +0000
Message-ID: <441266.c3267350927@nixpkgs.nixlore.dev>
In-Reply-To: <441266@nixpkgs.nixlore.dev>
References: <441266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441266#issuecomment-3267350927
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> x86_64-linux
> ❌ 1 package failed to build:
>     balatro

The build failure is expected when running in GitHub Actions, as it does not have access to the unfree Balatro .exe file.

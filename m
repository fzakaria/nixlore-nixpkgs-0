From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Thu, 16 Oct 2025 08:03:26 +0000
Message-ID: <452228.c3409686826@nixpkgs.nixlore.dev>
In-Reply-To: <452228@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#issuecomment-3409686826
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please remove `with lib;` and add `lib.` as needed. (`with lib;` is a very large import and weighs down the build.)

@sarahec Good call, done.

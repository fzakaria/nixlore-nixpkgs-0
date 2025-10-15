From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {gpclient,gpauth}: add darwin support
Date: Wed, 15 Oct 2025 23:36:58 +0000
Message-ID: <452228.r3342650085@nixpkgs.nixlore.dev>
In-Reply-To: <452228@nixpkgs.nixlore.dev>
References: <452228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452228#pullrequestreview-3342650085
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please remove `with lib;` and add `lib.` as needed. (`with lib;` is a very large import and weighs down the build.)

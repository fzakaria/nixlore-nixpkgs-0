From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: disable structuredAttrs
Date: Thu, 17 Jul 2025 16:44:51 +0000
Message-ID: <425561.c3084734862@nixpkgs.nixlore.dev>
In-Reply-To: <425561@nixpkgs.nixlore.dev>
References: <425561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425561#issuecomment-3084734862
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point! I also found this https://github.com/NixOS/nixpkgs/blob/11bd9cae88ea742aaafd06a5af450092bd56e0c4/pkgs/build-support/testers/expect-failure.sh#L46-L50 so this behavior is definitely not unheard of in nixpkgs.

Do you have any ideas on how to improve the `postFixup` hook?

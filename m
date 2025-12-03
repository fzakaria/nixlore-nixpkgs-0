From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Wed, 03 Dec 2025 12:50:00 +0000
Message-ID: <461327.c3606706019@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3606706019
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree that could be cool, but it would be a duplication of the environment variable. 

We would replace the old definition of the option with the new one. Nothing would change much, but we would document a new variable which has a default value for controlling systemd monitoring.

> Maybe we can start by hoping to get this PR as simple as it can be merged!

It is not about making it simple, but correct. With the new update, which could land in a few days, having the option to disable systemd monitoring would be more than welcome. Some users maybe do not want to track it and install more than is needed for their system.

@BonusPlay what is your opinion on this?

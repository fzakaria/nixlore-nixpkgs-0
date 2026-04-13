From: "dolphinau" <dolphinau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zammad: add gpg option
Date: Mon, 13 Apr 2026 11:35:46 +0000
Message-ID: <478033.c4236061918@nixpkgs.nixlore.dev>
In-Reply-To: <478033@nixpkgs.nixlore.dev>
References: <478033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478033#issuecomment-4236061918
X-GitHub-Login: dolphinau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello here,
This PR just adds pkgs.gnupg indeed.
I started working on this after experiencing errors when trying to enable the GPG feature in zammad.

However, I don't use zammad and just wanted to PoC the solution. In the end, I switched to another one because zammad didn't meet my needs.

This PR solves the error of #478032 that says that GPG command is not found.
However, because I don't use zammad, I didn't test the GPG integration further.

@riotbib seems to experience another issue not related to #478032 but still related do GPG usage in zammad.
If I understand well, adding gpg to the path is not enough, we must also ensure the gpg-agent is enabled.
If so, I'll suggest to open another issue to specify the problem.

Anyway, on my side I don't plan on working on this other issue because  I don't use zammad. 
So feel free to take any appropriate action with this PR !

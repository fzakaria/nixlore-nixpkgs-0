From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Sun, 01 Feb 2026 18:08:37 +0000
Message-ID: <485407.c3831637281@nixpkgs.nixlore.dev>
In-Reply-To: <485407@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#issuecomment-3831637281
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no further objections but I'm not sure adding an inherently insecure package is a good idea

I also think the `knownVulnerabilities` part should just be removed. I don't think the "known vulnerability" will ever be "fixed". The nature of openclaw is to be a possible footgun. 😁 Same goes for opencode, copilot-cli, claude-code, ... ️🤷🏻

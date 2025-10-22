From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-journal-gateway: remove assertion
Date: Wed, 22 Oct 2025 07:45:24 +0000
Message-ID: <453807.c3430876991@nixpkgs.nixlore.dev>
In-Reply-To: <453807@nixpkgs.nixlore.dev>
References: <453807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453807#issuecomment-3430876991
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we'd change the defaults for the user and system options to false so they match the default behavior of systemd-journal-gatewayd itself, but I'm not sure what the best procedure is to do that. 

I'd like to also see the default behaviour to be like systemd-journal-gatewayd itself (principle of least surprise). It might be ok to just change it, and add a release note entry. Would you be willing to add this to the PR, as a separate commit?

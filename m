From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattpocock-skills: init at 1.3.2
Date: Tue, 08 Dec 2026 08:24:32 +0000
Message-ID: <591632.c7510849977@nixpkgs.nixlore.dev>
In-Reply-To: <591632@nixpkgs.nixlore.dev>
References: <591632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591632#issuecomment-7510849977
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this more, it seems like the flake input argument could potentially apply to any package. Looking at `pkgs/README.md`, it seems like this is in scope: regular tagged releases, MIT license, 340k starts, etc. It seems like there's precedent for skills in nixpkgs too, such as `exa-agent-skills` and the `installAgentSkills` hook. Is the distinction dedicated skills collections vs. skills shipped alongside programs?

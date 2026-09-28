From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add default session_log setting back
Date: Mon, 28 Sep 2026 11:31:35 +0000
Message-ID: <567529.r5337940021@nixpkgs.nixlore.dev>
In-Reply-To: <567529@nixpkgs.nixlore.dev>
References: <567529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567529#pullrequestreview-5337940021
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos tests passed locally. 
But I don't like this pr. Logs are printed to stdout and stderr by default which can be captured by systemd, which is better than a file managed by ly itself, IMO.

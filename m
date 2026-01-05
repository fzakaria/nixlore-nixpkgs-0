From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/speechd: fails to start with no config file found
Date: Mon, 05 Jan 2026 18:04:40 +0000
Message-ID: <477219.c3711539298@nixpkgs.nixlore.dev>
In-Reply-To: <477219@nixpkgs.nixlore.dev>
References: <477219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477219#issuecomment-3711539298
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right you mean `"${cfg.package}/etc/speech-dispatcher"`, which is where it's supposed to be looked up.

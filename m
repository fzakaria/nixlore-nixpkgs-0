From: "MetehanYurtseven" <MetehanYurtseven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprvoice: init at version 0.1.13
Date: Mon, 09 Feb 2026 14:11:47 +0000
Message-ID: <480836.c3871958453@nixpkgs.nixlore.dev>
In-Reply-To: <480836@nixpkgs.nixlore.dev>
References: <480836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480836#issuecomment-3871958453
X-GitHub-Login: MetehanYurtseven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we also include whisper-cpp as an optional dependency, since it seems to use it to run models locally? We should also install shell completions.

I've adjusted everything as described in the comments and I've also added the shell completions. I've tested it with zsh and bash on my NixOS and its working for me. Does this look good now?

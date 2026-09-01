From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: dont stop trying to start
Date: Tue, 01 Sep 2026 10:44:09 +0000
Message-ID: <558477.c5492739457@nixpkgs.nixlore.dev>
In-Reply-To: <558477@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477#issuecomment-5492739457
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading the manpage, seems like always just adds restart on `Clean exit` compared to `on-failure`.

> I don't see the point of setting it to always since we don't want HA to restart e.g. if it's shutdown from the UI.

didn't even know this was an option. I just found :
https://github.com/user-attachments/assets/2687eca6-de12-4474-b7bb-400ee1bc9a8c

@EnovaMaker you dont see it in the commit because I removed it following  this comment https://github.com/NixOS/nixpkgs/pull/558477#discussion_r3896971834 . Shall I restore that part then @dotlambda ?

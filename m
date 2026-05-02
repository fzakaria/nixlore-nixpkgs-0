From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: add 'extraConfig' option
Date: Sat, 02 May 2026 15:21:02 +0000
Message-ID: <507312.c4364121604@nixpkgs.nixlore.dev>
In-Reply-To: <507312@nixpkgs.nixlore.dev>
References: <507312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507312#issuecomment-4364121604
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your awesome and thorough review! I changed everything according to your recommendation, but could not find an alternative to reading the file either... Kind of a bummer.

I thought about other tests I could implement for this new option, but could not think of any. Should I also add an assertion to check for the role of the instance and prevent the use of extraConfig?

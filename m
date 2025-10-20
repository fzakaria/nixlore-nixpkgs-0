From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: fix sql command on inexistant table
Date: Mon, 20 Oct 2025 09:13:13 +0000
Message-ID: <453604.c3421173204@nixpkgs.nixlore.dev>
In-Reply-To: <453604@nixpkgs.nixlore.dev>
References: <453604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453604#issuecomment-3421173204
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
Oups, meant to check `Tested basic functionality of all binary files, usually in ./result/bin/.` because I ran the module locally in my config and everything worked fine.
Sorry, really didn't try to lie there. And I should have definitely run the tests... I thought the CI would run them and would block merging in case of a failure 🤔 

Edit:
Oh, and I see that it worked only because I have `enableVectors = false`. I didn't try with `true` in which case it would have failed...

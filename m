From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos no longer boots since kernel 6.17
Date: Wed, 29 Oct 2025 21:15:00 +0000
Message-ID: <449939.c3464077917@nixpkgs.nixlore.dev>
In-Reply-To: <449939@nixpkgs.nixlore.dev>
References: <449939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449939#issuecomment-3464077917
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lemm1 Awesome work!

So, it's not tpm related. It's not bootloader-related. It only affects the 6.17 tree (report said 6.18 rc works). It somehow depends on the system. It's not random, it either hits or it doesn't, consistently. Which reduces the common factor to kernel 6.17 and something unknown. 

Fun fact: I recently started using `nh` as well... but you also used `nixos-rebuild` here for the tests, so scrap that one.

I'm currently running out of ideas. Let's see if the LLMs see something obvious.... (yes, I'm that desperate)

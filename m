From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-unwrapped: wrong GTK theme/font used after updating from 74cc63f to 8f0500b
Date: Thu, 23 Jul 2026 02:26:05 +0000
Message-ID: <540847.c5053636006@nixpkgs.nixlore.dev>
In-Reply-To: <540847@nixpkgs.nixlore.dev>
References: <540847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540847#issuecomment-5053636006
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I think I'm hitting a similar issue, but that PR doesn't fix it... As you can see, I get a basic serif font here:

https://github.com/user-attachments/assets/e0dcc5bf-c74c-48ae-bf1d-b276e170f3a7

But it's supposed to look like this:

https://github.com/user-attachments/assets/1fc53e46-73a1-40c6-a614-f4fde5f5433e

Quick testing suggest the problem is somewhere between 9a4f6ae01863e54ee7b753f3180bc8243ed4872a (good) and 77befb5308748d34478c5c395d6729da1aaa68f3 (bad, and is after the aforementioned PR), but given that a lot of the commits in-between have a non-cached firefox derivation, I can't reasonably bisect it anymore on my meager laptop ^^;

(fyi, i am on Ubuntu 25.04, edit: i can also reproduce it on 24.04)

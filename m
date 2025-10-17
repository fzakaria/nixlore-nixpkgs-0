From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pro-office-calculator: Display issues, font not loading
Date: Fri, 17 Oct 2025 15:14:58 +0000
Message-ID: <450983.c3415998003@nixpkgs.nixlore.dev>
In-Reply-To: <450983@nixpkgs.nixlore.dev>
References: <450983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450983#issuecomment-3415998003
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this for me, clicking only changes the color of the button momentarily and no number is displayed:
https://github.com/user-attachments/assets/c0c38011-5f3f-4891-8602-f65322189cc8

I may have found the source of that problem. I was using **Breeze Dark** theme. Switching between Breeze and its dark theme I can see the numbers while on the non-dark theme.

I'm not familiar why this is happening though, the Steam version works as expected with the dark theme.
Any ideias @pmiddend?

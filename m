From: "bertbesser" <bertbesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/keyd: command(chvt 2) doesn't work
Date: Fri, 27 Feb 2026 20:02:59 +0000
Message-ID: <479962.c3974839610@nixpkgs.nixlore.dev>
In-Reply-To: <479962@nixpkgs.nixlore.dev>
References: <479962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479962#issuecomment-3974839610
X-GitHub-Login: bertbesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I tried `xremap` in place of `keyd` and got similar behavior. For `xremap`, I could pinpoint it to

https://github.com/user-attachments/assets/743c34a1-3354-4ee4-80ed-df07b62eed44

an option that's also there for `keyd`, and which solved it for me. (Plus: Make sure that you get the path right. Try using `lib.getExe`)

Maybe it helps you?

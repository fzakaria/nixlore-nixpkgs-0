From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Sat, 23 Aug 2025 06:12:27 +0000
Message-ID: <435930.c3216374104@nixpkgs.nixlore.dev>
In-Reply-To: <435930@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#issuecomment-3216374104
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please fix the commit message.

Thank you for your review @dotlambda! 
I simplified the code as you suggested. 
There is no package update, it is just an example usage with actual sha.
Regarding the commit message I changed it, not sure if it is good enough since I am need to do project and the convention is not clear to me. If you prefer another please let me know exactly what you want me to add.

Another thing, there were no tested before. I added tested based on `fetchfirefoxaddon` but after running `nixpkgs-review` it says `tests.nixos-functions.nixos-test` are blacklisted. I am not sure I took a bad example or what to do in this case. Do you have an idea?

From: "sdaugherty" <sdaugherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: crashes associated with libgallium-25.2.6.so and nvidia cards
Date: Mon, 05 Jan 2026 07:03:54 +0000
Message-ID: <475673.c3709182510@nixpkgs.nixlore.dev>
In-Reply-To: <475673@nixpkgs.nixlore.dev>
References: <475673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475673#issuecomment-3709182510
X-GitHub-Login: sdaugherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[firefox-stack.txt](https://github.com/user-attachments/files/24428425/firefox-stack.txt)

Got another crash. However it doesn't look like the main firefox process actually dropped its core here, just the webextensions threads as they were going down with the ship. I'll check core dump settings and make sure the size isn't the issue.

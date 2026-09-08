From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophernicus: init at 3.1.1 with nixos module
Date: Tue, 08 Sep 2026 23:03:29 +0000
Message-ID: <443747.c5593068880@nixpkgs.nixlore.dev>
In-Reply-To: <443747@nixpkgs.nixlore.dev>
References: <443747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443747#issuecomment-5593068880
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I'm fine with comaintaining both.

Tested on aarch64-darwin with `sudo launchctl bootstrap system result/Library/LaunchDaemons/org.gophernicus.server.plist` and e.g. `curl gopher://127.0.0.1//caps.txt`, `curl gopher://127.0.0.1/` and `phetch localhost`. Seems to work fine without any issues now, including hostname detection 👍

I have not tested it on NixOS/Linux yet, but I assume you have, and I can try later this week if needed.

nixpkgs-review pr 443747
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443747`
Commit: `d086006f7a436a08e09fc9c7cd564f1e73420a85`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- gophernicus

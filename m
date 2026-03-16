From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 16 Mar 2026 20:32:37 +0000
Message-ID: <500431.c4070426777@nixpkgs.nixlore.dev>
In-Reply-To: <500431@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#issuecomment-4070426777
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 7z one is interesting, I swear I was able to install but it's prob cus I have it in path already. I wonder if it's also supposed to be bundled in the app, maybe we can remove the bundled version if it is.

Regarding old dependencies, they were removed at some point because gconf broke. Gtk2 and gconf are somewhat deprecated packages so I hesitate to add them back. However maybe they should be at least under another flag just so people can find them easier.

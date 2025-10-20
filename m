From: "Mshnwq" <Mshnwq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.dupes: init at 0-unstable-2025-10-16
Date: Mon, 20 Oct 2025 12:30:00 +0000
Message-ID: <452876.c3421865663@nixpkgs.nixlore.dev>
In-Reply-To: <452876@nixpkgs.nixlore.dev>
References: <452876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452876#issuecomment-3421865663
X-GitHub-Login: Mshnwq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, i'm not a Yazi user, so i have no idea how to test it. Can you test it with empty PATH?

Yes I've used my fork since then and the plugin works as describe in plugin repo alongside the other plugins no issues.

https://github.com/user-attachments/assets/8156fe03-91ce-4a10-9fde-e2ab4be9099c

and the tools do get self contained within the plugin
https://github.com/user-attachments/assets/69d9d640-ed29-42c2-853f-242f4da296b6

Thanks for saying to try out with empty path this lead me to find that spawingin a bash shell didnt work so i've also self-contained it and now works with empty path as well (I've been developing this plugin in a clean devenv shell which includes bash by default thats why I missed it) I am pretty confident now.

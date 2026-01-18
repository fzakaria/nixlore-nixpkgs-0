From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 2.1.0 -> 2.2.0
Date: Sun, 18 Jan 2026 19:39:17 +0000
Message-ID: <480406.c3765661239@nixpkgs.nixlore.dev>
In-Reply-To: <480406@nixpkgs.nixlore.dev>
References: <480406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480406#issuecomment-3765661239
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I am looking for is simply using the latest version since I couldn't find the documentation for previous version(s) so I actually don't know if the config I have in place is truly correct and compatible with my installation, without digging deep into the code on git ofc.

That's a little unfortunate that the website only has the latest stable documentation.

I think the easiest solution is looking at the [v1 docs from source](https://github.com/pocket-id/website/tree/d72992f985b387f4a7a51923b48034948ee75789/docs). From the rendered website at https://pocket-id.org/docs, on the sidebar each category should correspond to a folder in the source, and each item in a category should be a markdown file. While GitHub renders these markdown files, of course it's not as good on the website, especially that some markups/scripts don't render as expected (e.g. an iframe with a youtube video is just HTML). For a nicer render you can git clone the website, checkout a commit before v2 (like d72992f985b387f4a7a51923b48034948ee75789) and [build the website](https://github.com/pocket-id/website?tab=readme-ov-file#setup).

A more complicated solution is looking at the [v2 migration guide](https://pocket-id.org/docs/setup/major-releases/migrate-v2) and the [releases](https://github.com/pocket-id/pocket-id/releases) from 2.0.0 to 2.2.0, and trying to figure out how did the v1 docs look.

> I was hoping for getting pocket-id to v2.2.0 without having to use the unstable branch. Am I correct to assume the new versions will only be released to 26.05 on May or June?

Yes, it should be released around that time :)

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DMG unpack hook extracts APFS stream files, breaking bundle signatures on macOS
Date: Wed, 09 Sep 2026 12:08:46 +0000
Message-ID: <561556.c5601581951@nixpkgs.nixlore.dev>
In-Reply-To: <561556@nixpkgs.nixlore.dev>
References: <561556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561556#issuecomment-5601581951
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was a solution developed via OP prompting an LLM and happened to work in the case of bbedit (which I tested, since I do have a machine). But this makes me wonder if this is a bug in 7zip, or if it can be prevented with an extraction flag. I haven't heard of "alternate data streams" until today.

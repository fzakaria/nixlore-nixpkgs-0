From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Nim Programing Language
Date: Wed, 12 Nov 2025 15:04:55 +0000
Message-ID: <460877.c3522409716@nixpkgs.nixlore.dev>
In-Reply-To: <460877@nixpkgs.nixlore.dev>
References: <460877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460877#issuecomment-3522409716
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@eclairevoyant](https://github.com/eclairevoyant), Is there an existing issue (or reproducible example) for what you are describing?

Basically if you provide a branch reference for a dependency in the `.nimble` file, it doesn't resolve that reference into a specific commit. So even the "lockfile" is not really locked; it'll try to pull the latest commit on that branch, and fail if the branch has moved since the hash was calculated.

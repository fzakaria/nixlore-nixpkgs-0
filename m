From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: 2.0.1.19 -> 2.1.1.4
Date: Fri, 15 May 2026 12:44:51 +0000
Message-ID: <516773.c4459860014@nixpkgs.nixlore.dev>
In-Reply-To: <516773@nixpkgs.nixlore.dev>
References: <516773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516773#issuecomment-4459860014
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's maybe enough if the error handling of that part checked for the existence of a nuget.config in another directory, or at least hinted it in the message.

It already does search for all the nuget.config files in order to patch them, so probably what it needs to do is gather the sources from all of them and check them all in nuget-to-json.  That shouldn't be too hard.

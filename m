From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annot: init at 0.19.0
Date: Thu, 06 Aug 2026 14:19:48 +0000
Message-ID: <520338.c5205920734@nixpkgs.nixlore.dev>
In-Reply-To: <520338@nixpkgs.nixlore.dev>
References: <520338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520338#issuecomment-5205920734
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any idea why that is? the Code did look innocent to me.

@dwt : You are right, the problem was not with the package script.

I had a chat with the author of the tool @denolehov and there was some minor mishap upstream and the release had to be re-tagged causing the hash mismatch.

I have pushed some fixes to address this, and hopefully it should unbreak the build.

I shall shortly re-post the results from the Linux and Darwin runs.

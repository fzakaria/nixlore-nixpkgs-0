From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/treewide: use `lib.getExe` or `lib.getExe'` when possible
Date: Fri, 02 Oct 2026 22:45:08 +0000
Message-ID: <567511.c5962649462@nixpkgs.nixlore.dev>
In-Reply-To: <567511@nixpkgs.nixlore.dev>
References: <567511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567511#issuecomment-5962649462
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A common problem pattern that I found was that lib was not imported before its use in the examples.

@friedow Thanks, I had done that in one place and forgot to do it for the others. I also found more in addition to the ones you pointed out in your review, so fixed those as well!

> We could add a new document for "how to get 'lib'" and other FAQ / patterns if that doesnt exist yet

@hsjobeki Perhaps that's something for a separate PR? I'm not sure where to put that :sweat_smile:

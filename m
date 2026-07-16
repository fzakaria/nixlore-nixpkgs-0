From: "IamSmeagol" <IamSmeagol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] papermc: update versions, migrate updateScript to api v3
Date: Thu, 16 Jul 2026 01:52:26 +0000
Message-ID: <541251.c4987299338@nixpkgs.nixlore.dev>
In-Reply-To: <541251@nixpkgs.nixlore.dev>
References: <541251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541251#issuecomment-4987299338
X-GitHub-Login: IamSmeagol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for all the suggestions! I'm going to squash and rebase, then start working on adding jre

Sorry about the java issue. I saw it too when I tried to run the server, but didn't realize that the papermc package should provide java. It makes sense that it should though :sweat_smile:  

I now have `update.py` and `versions.json` storing Java Versions  (locally). I plan to work on adding it to the derivation tomorrow.

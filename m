From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Sun, 02 Aug 2026 18:41:04 +0000
Message-ID: <547607.c5159793876@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5159793876
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've given this branch a try. Awesome work, I can see it wasn't trivial to package this.

During scan I saw it was complaining about not finding [RAHasher](https://github.com/LeXofLeviafan/RAHasher) in PATH, which isn't in nixpkgs:
https://github.com/user-attachments/assets/b0eb3232-2be9-4baf-a5e3-be53ef1fadf3

So I packaged it and after successful build and test, I went ahead and made a PR in your fork: https://github.com/DenzoNL/nixpkgs/pull/1

Other than that it's happily scanning away and I could already play a few GB games in the browser.

From: "activexray" <activexray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kicost: init at 1.1.20
Date: Sat, 04 Oct 2025 22:57:55 +0000
Message-ID: <447551.c3368589638@nixpkgs.nixlore.dev>
In-Reply-To: <447551@nixpkgs.nixlore.dev>
References: <447551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447551#issuecomment-3368589638
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient 

> Can you run the on tests each packages using nativeCheckInputs = [ pytestCheckHook ]; 

So, I just spent a few hours on this - none of them work :sweat_smile:. The *api library tests require production keys, so not so helpful. And the main `kicost` bin's test not only do some funky stuff that did not play well with the test environment (which I managed to figure out how to patch), but then the tests didn't pass anyway.

The resulting program, however, works perfectly fine.

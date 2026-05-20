From: "demic-dev" <demic-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gephipy: init at 0.0.2
Date: Wed, 20 May 2026 16:39:15 +0000
Message-ID: <501711.c4500550061@nixpkgs.nixlore.dev>
In-Reply-To: <501711@nixpkgs.nixlore.dev>
References: <501711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501711#issuecomment-4500550061
X-GitHub-Login: demic-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we run those tests https://github.com/gephi/gephipy/blob/main/test/test_scenario.py ?

Pypi's sdist doesn't include the `test/` folder, so tests can't be run. Should I fetch from GitHub or is it okay to just leave a comment, as I did:

>` # Sdist on pypi doesn't include test/ folder. Therefore, I can't run tests.`

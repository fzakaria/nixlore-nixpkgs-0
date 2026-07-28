From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.patchright: disable python metadata check
Date: Tue, 28 Jul 2026 18:58:03 +0000
Message-ID: <545878.c5108466025@nixpkgs.nixlore.dev>
In-Reply-To: <545878@nixpkgs.nixlore.dev>
References: <545878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545878#issuecomment-5108466025
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec I'm not sure what you tried but I bet at least with fetchPypi it would work. We should build from source though.

@dotlambda upstream has a [misconfigured `pyproject.toml`](https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/blame/26332af6052a4e0f1cdff7642757ce92de82cd7e/pyproject.toml):

Filed https://github.com/Kaliiiiiiiiii-Vinyzu/patchright-python/issues/119

Disabling the metadata check seems to be the one workaround short of vendoring our own pyproject.toml

P.S. Even PyPi's CI rejects it: https://www.piwheels.org/project/patchright/

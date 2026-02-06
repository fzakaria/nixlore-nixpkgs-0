From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: uv
Date: Fri, 06 Feb 2026 11:24:03 +0000
Message-ID: <487564.c3859871697@nixpkgs.nixlore.dev>
In-Reply-To: <487564@nixpkgs.nixlore.dev>
References: <487564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487564#issuecomment-3859871697
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would this fit/work for your use case?
```
  shellHook = ''
    uv sync
    source .venv/bin/activate
    # uv add ... / uv pip install …
  '';
```
